    namespace ALProject.ALProject;

using Microsoft.Sales.Customer;

report 50103 Chicken_Customer_Report
{
    ApplicationArea = All;
    Caption = 'Chicken_Customer_Report';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'Chicken_Customer_Report.rdl';
    DefaultLayout = RDLC;
    dataset
    {
        dataitem(Customer; Customer)
        {
            column(Customer_No; "No."){}
            column(Customer_Name; "Name"){}
            column(Customer_City; "City"){}


            dataitem(Chicken;Chicken)
            {
                DataItemLink = "Customer No" = field("No.");

                column(Chicken_No; No){}
                column(Chicken_Description; Description){}
                column(Chicken_Type_Description;"Chicken Type Description") {}
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(FilterGroup)
                {
                    field(CustomerFilter; Customer."No.")
                    {
                        ApplicationArea = All;
                    }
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
