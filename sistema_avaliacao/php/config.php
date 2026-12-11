<?php
/**
 * config.php — Configuração da Aplicação
 * Sistema de Avaliação — Introdução à Enfermagem (EN_430)
 * 
 * Versão PHP + JavaScript
 */

// ─── Caminhos ───────────────────────────────────────────────
define('BASE_PATH', __DIR__);
// APP_DB_PATH permite apontar para um volume persistente (ex.: /data no Coolify)
define('DB_PATH', getenv('APP_DB_PATH') ?: BASE_PATH . '/avaliacao.db');
define('VIEWS_PATH', BASE_PATH . '/views');
define('ASSETS_PATH', BASE_PATH . '/assets');
define('QUESTOES_POR_AVALIACAO', 20);

// Prefixos usados pelo script legado scripts/recriar_questoes.php para multiplicar
// os 495 enunciados em 2.803 registros. Uma cópia com prefixo é o MESMO enunciado:
// chaveEnunciado() remove estes prefixos para o sorteio não repetir a questão.
define('PREFIXOS_ENUNCIADO_LEGADO', [
    'Considerando seus conhecimentos, ',
    'Assinale a alternativa correta: ',
    'Sobre o tema, é correto afirmar que ',
    'Em relação a este assunto, ',
    'Analise a seguinte questão: ',
]);

// ─── Segurança ──────────────────────────────────────────────
// Segredos vêm SOMENTE do ambiente: não há valor padrão no código.
// ADMIN_SECRET é lido no momento do uso por segredoAdmin() (functions.php).
// Sem valor válido (>= ADMIN_SECRET_MIN_LEN caracteres) o painel
// administrativo fica desabilitado; o restante da aplicação segue no ar.
define('ADMIN_SECRET_MIN_LEN', 12);

// ─── Sessão ─────────────────────────────────────────────────
define('SESSION_LIFETIME', 86400); // 24 horas

// ─── Consentimento e privacidade ──────────────────────────
// Versão do consentimento registrada no cadastro. Deve acompanhar a
// versão da Política de Privacidade (docs/juridico/POLITICA_DE_PRIVACIDADE.md).
define('CONSENTIMENTO_VERSAO', '1.0');
// Arquivo Markdown exibido em /politica-de-privacidade (copiado no Dockerfile).
define('POLITICA_MD_PATH', getenv('POLICY_MD_PATH') ?: __DIR__ . '/politica.md');

// ─── Retenção de contas inativas (Política, item 8.2) ─────
// Meses sem acesso até o aviso por e-mail e dias de carência até a exclusão.
define('INATIVIDADE_MESES', max(1, (int)(getenv('INACTIVITY_MONTHS') ?: 24)));
define('INATIVIDADE_GRACA_DIAS', max(1, (int)(getenv('INACTIVITY_GRACE_DAYS') ?: 30)));
// URL pública usada nos e-mails (sem barra final).
define('APP_URL', rtrim(getenv('APP_URL') ?: 'https://en430.appservice.tec.br', '/'));
// Transporte de e-mail: 'log' registra sem enviar; 'mail' usa mail() do PHP.
define('MAIL_TRANSPORT', getenv('MAIL_TRANSPORT') ?: 'log');
define('MAIL_FROM', getenv('MAIL_FROM') ?: 'privacidade@en430.appservice.tec.br');

// ─── Rate Limiting (Login) ───────────────────────────────────
define('LOGIN_MAX_ATTEMPTS', 5);    // Máximo de tentativas antes do bloqueio
define('LOGIN_TIMEOUT', 60);        // Tempo de bloqueio em segundos (1 minuto)

// ─── Modo Debug ─────────────────────────────────────────────
define('DEBUG', getenv('APP_DEBUG') === '1' || getenv('APP_DEBUG') === 'true');
