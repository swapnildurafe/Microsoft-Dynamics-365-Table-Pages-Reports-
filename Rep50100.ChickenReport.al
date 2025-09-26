namespace ALProject.ALProject;

report 50101 Chicken_Report
{
    ApplicationArea = All;
    Caption = 'Chicken_Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;

    RDLCLayout = 'Chicken_Report.rdl';
    dataset
    {
        dataitem(Chicken; Chicken)
        {
            column(No; No)
            {
            }
            column(CustomerNo; "Customer No")
            {
            }
            column(Location; Location)
            {
            }
            column(Description; Description)
            {
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
}
