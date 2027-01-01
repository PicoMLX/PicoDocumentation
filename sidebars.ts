import type {SidebarsConfig} from '@docusaurus/plugin-content-docs';

const sidebars: SidebarsConfig = {
  tutorialSidebar: [
    {
      type: 'category',
      label: 'Introduction',
      items: ['user-guide/about-this-manual', 'user-guide/quick-start-roadmap'],
    },
    {
      type: 'category',
      label: 'PicoOne',
      items: [
        'user-guide/picoone/start-a-chat-in-picoone',
        'user-guide/picoone/connect-picoone-to-pico-server',
        'user-guide/picoone/search-documents-in-picoone',
        'user-guide/picoone/use-local-tools-in-picoone',
      ],
    },
    {
      type: 'category',
      label: 'Getting Started with Pico AI Server',
      items: [
        'user-guide/getting-started/install-and-run-pico-ai-server',
        'user-guide/getting-started/configure-settings',
        'user-guide/getting-started/download-and-manage-models',
        'user-guide/getting-started/download-models-during-setup',
        'user-guide/getting-started/default-system-prompt',
        'user-guide/getting-started/connect-a-client',
        'user-guide/getting-started/use-the-pico-cli',
        'user-guide/getting-started/use-the-menu-bar-menu',
        'user-guide/getting-started/check-app-and-engine-versions',
      ],
    },
    {
      type: 'category',
      label: 'Networking & Sharing',
      items: [
        'user-guide/networking/lan-sharing-basics',
        'user-guide/networking/hostnames-ip-addresses-and-what-to-copy',
        'user-guide/networking/use-https',
        'user-guide/networking/bonjour-discovery',
        'user-guide/networking/mac-cluster',
        'user-guide/networking/set-up-a-mac-cluster',
        'user-guide/networking/troubleshoot-a-mac-cluster',
      ],
    },
    {
      type: 'category',
      label: 'WebUI',
      items: [
        'user-guide/webui/use-the-webui',
        'user-guide/webui/view-the-dashboard',
        'user-guide/webui/preview-rich-content',
        'user-guide/webui/open-web-chat-and-launch-client-apps',
        'user-guide/webui/schedule-tasks-in-chat',
        'user-guide/webui/work-across-chats',
        'user-guide/webui/share-a-chat',
        'user-guide/webui/manage-your-files',
        'user-guide/webui/talk-with-live-voice',
        'user-guide/webui/format-documents-with-a-paired-mac',
      ],
    },
    {
      type: 'category',
      label: 'MCP & Tools',
      items: [
        'user-guide/enable-built-in-tools',
        'user-guide/pico-sandbox',
        'user-guide/accounts-and-tool-permissions',
      ],
    },
    {
      type: 'category',
      label: 'Documents',
      items: [
        'user-guide/documents/search-your-documents',
      ],
    },
    {
      type: 'category',
      label: 'Monitoring',
      items: ['user-guide/monitoring/monitor-inference-activity'],
    },
    {
      type: 'category',
      label: 'Reference',
      items: [
        'reference/endpoint-summary',
        'reference/concurrency-and-throughput',
        'reference/models/models-api',
        'reference/chat/chat-api',
        'reference/chat/generate-api',
        'reference/conversations/conversations-api',
        'reference/openresponses-api',
        'reference/scheduled-tasks-api',
        'reference/embeddings/embeddings-api',
        'reference/retrieval/files-and-vector-stores-api',
      ],
    },
  ],
};

export default sidebars;
