<#ftl output_format="HTML" auto_esc=true>
<#macro content>
  <#if (properties.showDemoUsernames!"false") == "true">
    <#assign demoPasswords = {"patient": properties.demoPatientPassword!"", "doctor": properties.demoDoctorPassword!"", "admin": properties.demoAdminPassword!"", "hospital": properties.demoHospitalPassword!"", "auditor": properties.demoAuditorPassword!"", "researcher": properties.demoResearcherPassword!""}>
    <#assign publicDemo = (properties.demoConsentMode!"") == "local-demo"
      && (properties.demoResearchMode!"") == "synthetic-demo">
    <#assign demoUsers = {"patient": "Patient", "doctor": "Doctor", "admin": "Network Admin", "hospital": "Hospital Admin", "auditor": "Security Auditor", "researcher": "Researcher"}>
    <details class="lhc-demo-accounts"<#if publicDemo> open data-lhc-public-demo</#if>>
      <summary>Demo login details</summary>
      <p>Use the password shown for your portal role.</p>
      <table aria-label="Demo login details">
        <thead><tr><th scope="col">Role</th><th scope="col">Username</th><th scope="col">Password</th></tr></thead>
        <tbody>
          <#list demoUsers as username, role>
            <tr><th scope="row">${role}</th><td><code>${username}</code></td><td><code>${demoPasswords[username]}</code></td></tr>
          </#list>
        </tbody>
      </table>
    </details>
  </#if>
</#macro>
