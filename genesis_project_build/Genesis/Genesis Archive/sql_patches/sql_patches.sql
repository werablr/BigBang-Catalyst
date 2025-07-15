<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Genesis Dashboard</title>
  <style>
    .project-card {
      border: 1px solid #ccc;
      padding: 1em;
      margin: 1em 0;
      border-radius: 5px;
    }
    .status-badge {
      background-color: #eee;
      padding: 0.2em 0.5em;
      border-radius: 3px;
    }
    .status-live {
      background-color: #4CAF50;
      color: white;
    }
    .status-draft {
      background-color: #FFC107;
      color: black;
    }
    .status-blocked {
      background-color: #F44336;
      color: white;
    }
  </style>
</head>
<body>
  <div>
    <input type="text" id="nameFilter" placeholder="Search by name" />
    <select id="statusFilter">
      <option value="">All Statuses</option>
      <option value="pending">Pending</option>
      <option value="live">Live</option>
      <option value="draft">Draft</option>
      <option value="blocked">Blocked</option>
    </select>
  </div>
  <div id="project-container"></div>

  <script>
    window.onload = fetchProjects;
    async function fetchProjects() {
      const { data, error } = await supabase
        .from('projects')
        .select('id, name, governance_state, dashboard_url');

      if (error) {
        console.error('Error loading projects:', error);
        return;
      }

      const container = document.getElementById('project-container');
      container.innerHTML = ''; // clear existing

      const nameQuery = document.getElementById('nameFilter').value.toLowerCase();
      const statusQuery = document.getElementById('statusFilter').value.toLowerCase();

      const filteredData = data.filter(project => {
        return (
          project.name.toLowerCase().includes(nameQuery) &&
          (statusQuery === '' || project.governance_state.toLowerCase() === statusQuery)
        );
      });

      filteredData.forEach(project => {
        const card = document.createElement('div');
        card.className = 'project-card';

        card.innerHTML = `
          <h3>${project.name}</h3>
          <p><strong>Status:</strong> 
            <span 
              class="status-badge status-${project.governance_state.toLowerCase()}" 
              onclick="showGovernanceHistory('${project.id}')"
            >
              ${project.governance_state}
            </span>
          </p>
          <a href="${project.dashboard_url}" target="_blank">View Dashboard</a>
        `;

        container.appendChild(card);
      });
    }

    document.getElementById('nameFilter').addEventListener('input', fetchProjects);
    document.getElementById('statusFilter').addEventListener('change', fetchProjects);

    supabase
      .channel('public:projects')
      .on(
        'postgres_changes',
        { event: '*', schema: 'public', table: 'projects' },
        (payload) => {
          console.log('🔄 Detected change:', payload);
          fetchProjects();
        }
      )
      .subscribe();

    async function showGovernanceHistory(projectId) {
      alert(`TODO: Fetch history for project ${projectId}`);
    }
  </script>
</body>
</html>