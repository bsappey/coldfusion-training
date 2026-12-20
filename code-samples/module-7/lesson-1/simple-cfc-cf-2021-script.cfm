<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Simple CFC (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
<!--- Script equivalent: components/Person.cfc --->
component {
    property name="firstName" type="string";
    property name="lastName" type="string";

    public Person function init(required string firstName, required string lastName) {
        variables.firstName = arguments.firstName;
        variables.lastName = arguments.lastName;
        return this;
    }

    public string function getFullName() {
        return variables.firstName & " " & variables.lastName;
    }
}
</cfscript>
