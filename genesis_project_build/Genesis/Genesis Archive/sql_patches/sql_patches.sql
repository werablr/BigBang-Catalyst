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
  </style>
</head>
<body>
  <div id="project-container"></div>

  <script>
    window.onload = async function fetchProjects() {
      const { data, error } = await supabase
        .from('projects')
        .select('id, name, governance_state, dashboard_url');

      if (error) {
        console.error('Error loading projects:', error);
        return;
      }

      const container = document.getElementById('project-container');
      container.innerHTML = ''; // clear existing

      data.forEach(project => {
        const card = document.createElement('div');
        card.className = 'project-card';

        card.innerHTML = `
          <h3>${project.name}</h3>
          <p><strong>Status:</strong> <span class="status-badge">${project.governance_state}</span></p>
          <a href="${project.dashboard_url}" target="_blank">View Dashboard</a>
        `;

        container.appendChild(card);
      });
    };
  </script>
</body>
</html>