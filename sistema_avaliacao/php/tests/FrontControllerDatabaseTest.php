<?php
/**
 * FrontControllerDatabaseTest — Testes das rotas que acessam banco de dados
 *
 * O banco de teste (avaliacao_test_ctrl.db) é gerenciado explicitamente:
 *   1. criarBancoTeste()  — cria schema + 10 questões
 *   2. Pre-popula dados (estudante, avaliação) via PDO direto
 *   3. captureRouteOutput() — usa o DB existente e executa a rota
 *   4. Verifica output e/ou estado do DB
 *   5. limparBancoTeste() — remove o DB no tearDown
 *
 * NOTA: Não usa @runInSeparateProcess para que o xdebug conte a cobertura
 * destes testes. O session_destroy() + session_start() em captureRouteOutput()
 * garante estado de sessão limpo entre execuções.
 */

class FrontControllerDatabaseTest extends PHPUnit\Framework\TestCase
{
    private string $projectRoot;
    private string $dbFile;
    private bool $dbCreated = false;

    protected function setUp(): void
    {
        $this->projectRoot = dirname(__DIR__);
        $this->dbFile = $this->projectRoot . '/avaliacao_test_ctrl.db';
        $this->dbCreated = false;
    }

    protected function tearDown(): void
    {
        if ($this->dbCreated) {
            $this->limparBancoTeste();
        }
    }

    private function dbPath(): string
    {
        return $this->dbFile;
    }

    /**
     * Cria banco SQLite de teste com schema completo e 10 questões
     */
    private function criarBancoTeste(): PDO
    {
        @unlink($this->dbPath());
        $this->dbCreated = true;
        $pdo = new PDO("sqlite:" . $this->dbPath());
        $pdo->exec("PRAGMA foreign_keys = ON");
        $pdo->exec("
            CREATE TABLE estudantes (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                nome TEXT NOT NULL, telefone TEXT, data_nascimento TEXT,
                email TEXT UNIQUE NOT NULL, senha_hash TEXT NOT NULL,
                data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            CREATE TABLE questoes (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                modulo INTEGER NOT NULL CHECK(modulo BETWEEN 1 AND 10),
                dificuldade TEXT NOT NULL DEFAULT 'Médio',
                texto TEXT NOT NULL, opcao_a TEXT NOT NULL, opcao_b TEXT NOT NULL,
                opcao_c TEXT NOT NULL, opcao_d TEXT NOT NULL,
                resposta TEXT NOT NULL CHECK(resposta IN ('A','B','C','D'))
            );
            CREATE TABLE avaliacoes (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                estudante_id INTEGER NOT NULL,
                data_inicio TIMESTAMP DEFAULT CURRENT_TIMESTAMP, data_fim TIMESTAMP,
                total_questoes INTEGER NOT NULL, questoes_ids TEXT NOT NULL,
                respostas TEXT, resultado TEXT, pontuacao INTEGER,
                status TEXT DEFAULT 'em_andamento',
                FOREIGN KEY (estudante_id) REFERENCES estudantes(id)
            );
        ");
        $pdo->exec("INSERT INTO questoes (modulo, dificuldade, texto, opcao_a, opcao_b, opcao_c, opcao_d, resposta) VALUES
            (1,'Fácil','Teórica das Necessidades?','Florence','Wanda Horta','Jean Watson','Leininger','B'),
            (1,'Médio','SAE regulamentada pela?','240/2000','358/2009','429/2012','564/2017','B'),
            (2,'Fácil','Etapas da SAE?','3','4','5','6','C'),
            (2,'Difícil','Diagnóstico privativo do?','Médico','Enfermeiro','Técnico','Farmacêutico','B'),
            (3,'Fácil','Afebril significa?','Com febre','Sem febre','Febre alta','Febre baixa','B'),
            (3,'Médio','Cianose significa?','Palidez','Azulada','Avermelhado','Amarelado','B'),
            (4,'Fácil','Certos da medicação?','5','7','9','10','B'),
            (5,'Fácil','Absorção mais rápida?','IM','EV','SC','ID','B'),
            (1,'Difícil','Dor intensa pós-op?','Lazer','Conforto','Autoestima','Religiosidade','B'),
            (2,'Médio','NANDA-I é para?','Intervenções','Diagnósticos','Resultados','Medicamentos','B')");
        return $pdo;
    }

    private function limparBancoTeste(): void
    {
        @unlink($this->dbPath());
        $this->dbCreated = false;
    }

    /**
     * Cria um estudante de teste e retorna seus dados
     */
    private function criarEstudanteTeste(PDO $pdo, ?string $versaoConsentimento = CONSENTIMENTO_VERSAO): array
    {
        $hash = password_hash('1234', PASSWORD_BCRYPT, ['cost' => 12]);

        // O schema de teste é criado sem as colunas de consentimento (banco legado);
        // a rota as adiciona via ensureSchemaUpgrades(), mas o INSERT direto precisa delas.
        $colunas = array_column($pdo->query("PRAGMA table_info(estudantes)")->fetchAll(PDO::FETCH_ASSOC), 'name');
        if (!in_array('consentimento_versao', $colunas, true)) {
            $pdo->exec("ALTER TABLE estudantes ADD COLUMN consentimento_em TIMESTAMP");
            $pdo->exec("ALTER TABLE estudantes ADD COLUMN consentimento_versao TEXT");
        }

        $pdo->prepare("INSERT INTO estudantes (nome, telefone, email, senha_hash, consentimento_em, consentimento_versao) VALUES (?,?,?,?,?,?)")
            ->execute([
                'Maria Teste', '11999999999', 'maria@teste.com', $hash,
                $versaoConsentimento === null ? null : date('Y-m-d H:i:s'),
                $versaoConsentimento,
            ]);
        $stmt = $pdo->query("SELECT * FROM estudantes WHERE email='maria@teste.com'");
        return $stmt->fetch();
    }

    /**
     * Cria uma avaliação concluída no banco de teste
     */
    private function criarAvaliacaoTeste(PDO $pdo, int $estudanteId): int
    {
        $ids = $pdo->query("SELECT id FROM questoes LIMIT 3")->fetchAll(PDO::FETCH_COLUMN);
        $respostas = []; $resultado = [];
        foreach ($ids as $qid) {
            $respostas[(string)$qid] = 'B';
            $resultado[(string)$qid] = ['correta'=>true,'resposta_estudante'=>'B','resposta_correta'=>'B',
                'texto'=>'Teste','dificuldade'=>'Médio','modulo'=>1,
                'opcoes'=>['A'=>'A','B'=>'B','C'=>'C','D'=>'D']];
        }
        $pdo->prepare("INSERT INTO avaliacoes (estudante_id,total_questoes,questoes_ids,respostas,resultado,pontuacao,status)
            VALUES (?,?,?,?,?,?,'concluido')")
            ->execute([$estudanteId, count($ids), json_encode($ids),
                json_encode($respostas), json_encode($resultado), count($ids)]);
        return (int)$pdo->lastInsertId();
    }

    /**
     * Executa uma rota no index.php e retorna o HTML capturado.
     * O banco de teste deve ter sido criado via criarBancoTeste() antes.
     *
     * NOTA: Não usa @runInSeparateProcess. A sessão é totalmente resetada
     * com session_destroy() + session_start() para garantir isolamento.
     */
    private function captureRouteOutput(string $route, string $method = 'GET',
        array $post = [], array $session = [], array $server = []): string
    {
        if (!defined('PHPUNIT_TEST')) define('PHPUNIT_TEST', true);
        putenv('APP_DB_PATH=' . $this->dbPath());

        // Resetar sessão completamente para evitar contaminação entre testes
        if (session_status() === PHP_SESSION_ACTIVE) {
            session_destroy();
        }
        session_start();

        $_GET = ['url' => $route];
        $_POST = $post;
        $_SESSION = $session;
        $_SERVER = array_merge([
            'REQUEST_METHOD' => $method, 'SCRIPT_NAME' => '/index.php',
            'SERVER_PROTOCOL' => 'HTTP/1.1', 'HTTP_HOST' => '127.0.0.1',
            'SERVER_NAME' => '127.0.0.1', 'SERVER_PORT' => '80',
            'REMOTE_ADDR' => '127.0.0.1', 'REQUEST_URI' => '/' . $route,
            'QUERY_STRING' => '',
        ], $server);

        ob_start();
        try { include $this->projectRoot . '/index.php'; }
        finally { $output = ob_get_clean(); }
        session_write_close();
        closeDB(); // Resetar cache PDO para proximo teste
        return $output ?: '';
    }

    // ═══════════════════════════════════════════════════════
    // TESTES (sem @runInSeparateProcess para contar no coverage)
    // ═══════════════════════════════════════════════════════

    public function testCadastroComErroValidacao(): void
    {
        $this->criarBancoTeste();
        $output = $this->captureRouteOutput('cadastro', 'POST', [
            'csrf_token' => 'test_token',
            'nome' => '', 'email' => 'invalido', 'senha' => '12', 'confirmar_senha' => '34',
        ], ['csrf_token' => 'test_token']);
        $this->assertStringContainsString('obrigatório', $output);
        $this->assertStringContainsString('Email inválido', $output);
        $this->assertStringContainsString('mínimo', $output);
        $this->assertStringContainsString('não conferem', $output);
    }

    public function testCadastroComDadosValidos(): void
    {
        $this->criarBancoTeste();
        $this->captureRouteOutput('cadastro', 'POST', [
            'csrf_token' => 'test_token_123',
            'nome' => 'Novo Aluno', 'email' => 'aluno@teste.com',
            'senha' => '1234', 'confirmar_senha' => '1234',
            'consentimento' => '1',
        ], ['csrf_token' => 'test_token_123']);
        $pdo = new PDO("sqlite:" . $this->dbPath());
        $this->assertEquals(1, (int)$pdo->query("SELECT COUNT(*) FROM estudantes")->fetchColumn());

        // Consentimento registrado com data e versão (LGPD)
        $registro = $pdo->query("SELECT consentimento_em, consentimento_versao FROM estudantes")->fetch();
        $this->assertNotEmpty($registro['consentimento_em'], 'Data do consentimento deve ser gravada');
        $this->assertEquals(CONSENTIMENTO_VERSAO, $registro['consentimento_versao']);
        $pdo = null;
    }

    public function testCadastroSemConsentimentoNaoCriaConta(): void
    {
        $this->criarBancoTeste();
        $output = $this->captureRouteOutput('cadastro', 'POST', [
            'csrf_token' => 'test_token_123',
            'nome' => 'Sem Aceite', 'email' => 'semaceite@teste.com',
            'senha' => '1234', 'confirmar_senha' => '1234',
        ], ['csrf_token' => 'test_token_123']);

        $this->assertStringContainsString('Aviso de Tratamento de Dados', $output);
        $pdo = new PDO("sqlite:" . $this->dbPath());
        $this->assertEquals(0, (int)$pdo->query("SELECT COUNT(*) FROM estudantes")->fetchColumn());
        $pdo = null;
    }

    public function testPoliticaPrivacidadePublica(): void
    {
        $this->criarBancoTeste();
        $output = $this->captureRouteOutput('politica-de-privacidade');

        $this->assertStringContainsString('Política de Privacidade', $output);
        $this->assertStringContainsString('privacidade@en430.appservice.tec.br', $output);
        $this->assertStringContainsString('<table>', $output, 'Tabelas do Markdown devem ser renderizadas');
    }

    public function testExcluirContaRemoveEstudanteEAvaliacoes(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo);
        $this->criarAvaliacaoTeste($pdo, (int)$estudante['id']);
        $pdo = null;

        $this->captureRouteOutput('excluir-conta', 'POST', [
            'csrf_token' => 'test_token',
            'senha' => '1234',
            'confirmacao' => 'EXCLUIR',
        ], ['estudante_id' => (int)$estudante['id'], 'csrf_token' => 'test_token']);

        $pdo = new PDO("sqlite:" . $this->dbPath());
        $this->assertEquals(0, (int)$pdo->query("SELECT COUNT(*) FROM estudantes")->fetchColumn());
        $this->assertEquals(0, (int)$pdo->query("SELECT COUNT(*) FROM avaliacoes")->fetchColumn());
        $log = $pdo->query("SELECT acao FROM admin_log ORDER BY id DESC LIMIT 1")->fetchColumn();
        $this->assertEquals('exclusao_conta_titular', $log);
        $pdo = null;
    }

    public function testExcluirContaSenhaErradaMantemConta(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo);
        $pdo = null;

        $output = $this->captureRouteOutput('excluir-conta', 'POST', [
            'csrf_token' => 'test_token',
            'senha' => 'senha_errada',
            'confirmacao' => 'EXCLUIR',
        ], ['estudante_id' => (int)$estudante['id'], 'csrf_token' => 'test_token']);

        $this->assertStringContainsString('Senha incorreta', $output);
        $pdo = new PDO("sqlite:" . $this->dbPath());
        $this->assertEquals(1, (int)$pdo->query("SELECT COUNT(*) FROM estudantes")->fetchColumn());
        $pdo = null;
    }

    public function testLoginSenhaErrada(): void
    {
        $pdo = $this->criarBancoTeste();
        $this->criarEstudanteTeste($pdo);
        $pdo = null;
        $output = $this->captureRouteOutput('login', 'POST', [
            'csrf_token' => 'test_token',
            'email' => 'maria@teste.com', 'senha' => 'senha_errada',
        ], ['csrf_token' => 'test_token']);
        $this->assertStringContainsString('Email ou senha incorretos', $output);
    }

    public function testPainelRequerLogin(): void
    {
        $this->criarBancoTeste();
        $output = $this->captureRouteOutput('painel');
        $this->assertStringContainsString('Faça login', $output);
    }

    public function testPainelLogadoExibeDados(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo);
        $this->criarAvaliacaoTeste($pdo, (int)$estudante['id']);
        $pdo = null;
        $output = $this->captureRouteOutput('painel', 'GET', [], [
            'estudante_id' => (int)$estudante['id'],
            'estudante_nome' => $estudante['nome'],
        ]);
        $this->assertStringContainsString('Maria Teste', $output);
        $this->assertStringContainsString('Avaliações Realizadas', $output);
        $this->assertStringContainsString('Histórico', $output);
    }

    public function testPainelBloqueadoQuandoConsentimentoEstaDesatualizado(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo, '0.9');
        $pdo = null;

        $output = $this->captureRouteOutput('painel', 'GET', [], [
            'estudante_id' => (int)$estudante['id'],
            'estudante_nome' => $estudante['nome'],
        ]);

        $this->assertEmpty($output, 'Painel deve redirecionar para o reconsentimento');
        $flashes = $_SESSION['_flash'] ?? [];
        $this->assertStringContainsString('Atualizamos a Política de Privacidade', $flashes[0]['mensagem'] ?? '');
    }

    public function testReconsentimentoRegistraVersaoVigente(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo, null);
        $pdo = null;

        $output = $this->captureRouteOutput('reconsentimento', 'GET', [], [
            'estudante_id' => (int)$estudante['id'],
        ]);
        $this->assertStringContainsString('não registrada', $output);

        $this->captureRouteOutput('reconsentimento', 'POST', [
            'csrf_token' => 'test_token', 'consentimento' => '1',
        ], [
            'estudante_id' => (int)$estudante['id'],
            'csrf_token' => 'test_token',
        ]);

        $pdo = new PDO("sqlite:" . $this->dbPath());
        $row = $pdo->query("SELECT consentimento_em, consentimento_versao FROM estudantes WHERE id = " . (int)$estudante['id'])->fetch(PDO::FETCH_ASSOC);
        $this->assertEquals(CONSENTIMENTO_VERSAO, $row['consentimento_versao']);
        $this->assertNotEmpty($row['consentimento_em']);
        $log = $pdo->query("SELECT acao FROM admin_log ORDER BY id DESC LIMIT 1")->fetchColumn();
        $this->assertEquals('consentimento_atualizado', $log);
        $pdo = null;
    }

    public function testPainelLiberadoAposReconsentimento(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo, '0.9');
        $pdo = null;

        $this->captureRouteOutput('reconsentimento', 'POST', [
            'csrf_token' => 'test_token', 'consentimento' => '1',
        ], [
            'estudante_id' => (int)$estudante['id'],
            'csrf_token' => 'test_token',
        ]);

        $output = $this->captureRouteOutput('painel', 'GET', [], [
            'estudante_id' => (int)$estudante['id'],
            'estudante_nome' => $estudante['nome'],
        ]);

        $this->assertStringContainsString('Avaliações Realizadas', $output);
    }

    public function testProgressoLogado(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo);
        $this->criarAvaliacaoTeste($pdo, (int)$estudante['id']);
        $pdo = null;
        $output = $this->captureRouteOutput('progresso', 'GET', [], [
            'estudante_id' => (int)$estudante['id'],
        ]);
        $this->assertStringContainsString('Meu Progresso', $output);
    }

    public function testNovaAvaliacaoLogado(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo);
        $pdo = null;
        $this->captureRouteOutput('nova-avaliacao', 'POST', [
            'csrf_token' => 'test_token', 'dificuldade' => 'todas',
        ], [
            'estudante_id' => (int)$estudante['id'],
            'csrf_token' => 'test_token',
        ]);
        $pdoCheck = new PDO("sqlite:" . $this->dbPath());
        $this->assertEquals(1, (int)$pdoCheck->query("SELECT COUNT(*) FROM avaliacoes")->fetchColumn());
        $pdoCheck = null;
    }

    public function testNovaAvaliacaoNaoRepeteEnunciado(): void
    {
        $pdo = $this->criarBancoTeste();
        $pdo->exec("INSERT INTO questoes (modulo, dificuldade, texto, opcao_a, opcao_b, opcao_c, opcao_d, resposta) VALUES
            (3,'Fácil','Afebril significa?','Com febre','Sem febre','Febre alta','Febre baixa','B'),
            (3,'Fácil','Afebril significa?','Com febre','Sem febre','Febre alta','Febre baixa','B'),
            (3,'Fácil',' afebril  significa? ','Com febre','Sem febre','Febre alta','Febre baixa','B'),
            (3,'Médio','Cianose significa?','Palidez','Azulada','Avermelhado','Amarelado','B')");
        $estudante = $this->criarEstudanteTeste($pdo);
        $pdo = null;
        $this->captureRouteOutput('nova-avaliacao', 'POST', [
            'csrf_token' => 'test_token', 'dificuldade' => 'todas',
        ], [
            'estudante_id' => (int)$estudante['id'],
            'csrf_token' => 'test_token',
        ]);
        $pdoCheck = new PDO("sqlite:" . $this->dbPath());
        $av = $pdoCheck->query("SELECT total_questoes, questoes_ids FROM avaliacoes")->fetch(PDO::FETCH_ASSOC);
        $ids = json_decode($av['questoes_ids'], true);
        $in = implode(',', array_map('intval', $ids));
        $textos = $pdoCheck->query("SELECT texto FROM questoes WHERE id IN ($in)")->fetchAll(PDO::FETCH_COLUMN);
        $chaves = array_map('chaveEnunciado', $textos);
        $this->assertSame(10, (int)$av['total_questoes'], '10 enunciados únicos no banco de teste');
        $this->assertCount(10, $ids);
        $this->assertSame(count($chaves), count(array_unique($chaves)), 'Nenhum enunciado repetido na prova');
        $pdoCheck = null;
    }

    public function testAdminLoginSenhaErrada(): void
    {
        $this->criarBancoTeste();
        $output = $this->captureRouteOutput('admin-login', 'POST', [
            'csrf_token' => 'test_token', 'senha_admin' => 'senha_errada',
        ], ['csrf_token' => 'test_token']);
        $this->assertStringContainsString('incorreta', $output);
    }

    public function testAdminLoginSenhaCorreta(): void
    {
        $this->criarBancoTeste();
        $output = $this->captureRouteOutput('admin-login', 'POST', [
            'csrf_token' => 'test_token', 'senha_admin' => segredoAdmin(),
        ], ['csrf_token' => 'test_token']);
        $this->assertEmpty($output, 'Admin login deve redirecionar sem renderizar view');
        $this->assertTrue(!empty($_SESSION['admin_authenticated']));
    }

    public function testPostAdminNaoAutenticaMesmoComSenhaCorreta(): void
    {
        $this->criarBancoTeste();
        $this->captureRouteOutput('admin', 'POST', [
            'csrf_token' => 'test_token', 'senha_admin' => segredoAdmin(),
        ], ['csrf_token' => 'test_token']);
        $this->assertTrue(empty($_SESSION['admin_authenticated']),
            'POST /admin não pode autenticar: só /admin-login, com CSRF e rate limiting');
        $this->assertSame('admin-login', $_SESSION['_test_redirect'] ?? null);
    }

    public function testAvaliacaoNaoEncontrada(): void
    {
        $pdo = $this->criarBancoTeste();
        $estudante = $this->criarEstudanteTeste($pdo);
        $pdo = null;
        $output = $this->captureRouteOutput('avaliacao/99999', 'GET', [], [
            'estudante_id' => (int)$estudante['id'],
        ]);
        $this->assertEmpty($output, 'Deve redirecionar sem renderizar view');
        $flashes = $_SESSION['_flash'] ?? [];
        $this->assertNotEmpty($flashes, 'Deve haver flash message de erro');
        $this->assertStringContainsString('não encontrada', $flashes[0]['mensagem'] ?? '');
    }
}
