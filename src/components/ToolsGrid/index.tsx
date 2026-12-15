import type {ReactNode} from 'react';
import useBaseUrl from '@docusaurus/useBaseUrl';
import Heading from '@theme/Heading';

import styles from './index.module.css';

type Tool = {
  name: string;
  icon: string;
  url: string;
};

// Data-driven: adicionar ferramentas conforme os módulos avançam.
// Ícones em static/img/tools/ (Simple Icons, CC0 — cores oficiais da marca).
const tools: Tool[] = [
  {name: 'OWASP ZAP', icon: 'zap', url: 'https://www.zaproxy.org'},
  {name: 'Burp Suite', icon: 'burpsuite', url: 'https://portswigger.net/burp'},
  {name: 'Checkmarx', icon: 'checkmarx', url: 'https://checkmarx.com'},
  {name: 'Snyk', icon: 'snyk', url: 'https://snyk.io'},
  {name: 'Trivy', icon: 'trivy', url: 'https://trivy.dev'},
  {name: 'Qualys', icon: 'qualys', url: 'https://www.qualys.com'},
  {name: 'Metasploit', icon: 'metasploit', url: 'https://www.metasploit.com'},
  {name: 'Wireshark', icon: 'wireshark', url: 'https://www.wireshark.org'},
  {name: 'Kali Linux', icon: 'kalilinux', url: 'https://www.kali.org'},
  {name: 'Vault', icon: 'vault', url: 'https://www.vaultproject.io'},
  {name: 'Splunk', icon: 'splunk', url: 'https://www.splunk.com'},
  {name: 'Elastic', icon: 'elastic', url: 'https://www.elastic.co'},
  {name: 'Datadog', icon: 'datadog', url: 'https://www.datadoghq.com'},
  {name: 'Grafana', icon: 'grafana', url: 'https://grafana.com'},
  {name: 'Prometheus', icon: 'prometheus', url: 'https://prometheus.io'},
  {name: 'Cloudflare', icon: 'cloudflare', url: 'https://www.cloudflare.com'},
  {name: 'F5', icon: 'f5', url: 'https://www.f5.com'},
  {name: 'Docker', icon: 'docker', url: 'https://www.docker.com'},
  {name: 'Kubernetes', icon: 'kubernetes', url: 'https://kubernetes.io'},
  {name: 'Terraform', icon: 'terraform', url: 'https://developer.hashicorp.com/terraform'},
  {name: 'Ansible', icon: 'ansible', url: 'https://www.ansible.com'},
  {name: 'Jenkins', icon: 'jenkins', url: 'https://www.jenkins.io'},
  {name: 'GitLab', icon: 'gitlab', url: 'https://about.gitlab.com'},
  {name: 'GitHub Actions', icon: 'githubactions', url: 'https://github.com/features/actions'},
  {name: 'SonarQube', icon: 'sonarqubecloud', url: 'https://www.sonarsource.com/products/sonarqube/'},
  {name: 'Jira', icon: 'jira', url: 'https://www.atlassian.com/software/jira'},
  {name: 'Insomnia', icon: 'insomnia', url: 'https://insomnia.rest'},
  {name: 'OWASP', icon: 'owasp', url: 'https://owasp.org'},
];

export default function ToolsGrid(): ReactNode {
  const toolsImgBase = useBaseUrl('img/tools/');

  return (
    <section className={styles.toolsSection} aria-labelledby="tools-grid-title">
      <div className="container">
        <div className={styles.toolsHeader}>
          <span className={styles.toolsBadge}>LOADOUT</span>
          <Heading as="h2" id="tools-grid-title" className={styles.toolsTitle}>
            Arsenal do Security Engineer
          </Heading>
          <p className={styles.toolsSubtitle}>
            Ferramentas e plataformas citadas ao longo da trilha — scanners, vaults, SIEMs, pipelines e labs.
          </p>
        </div>
        <ul className={styles.grid}>
          {tools.map((tool) => (
            <li key={tool.name}>
              <a
                href={tool.url}
                target="_blank"
                rel="noopener noreferrer"
                className={styles.item}
                aria-label={`${tool.name} — site oficial`}>
                <span className={styles.itemIcon}>
                  <img src={`${toolsImgBase}${tool.icon}.svg`} alt="" loading="lazy" />
                </span>
                <span className={styles.itemName}>{tool.name}</span>
              </a>
            </li>
          ))}
        </ul>
      </div>
    </section>
  );
}
