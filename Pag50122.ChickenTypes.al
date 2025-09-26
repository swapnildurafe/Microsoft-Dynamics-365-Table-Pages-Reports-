namespace ALProject.ALProject;

page 50122 "Chicken Types"
{
    ApplicationArea = All;
    Caption = 'Chicken Types';
    PageType = List;
    SourceTable = "Chicken Type";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Enter the Chicken Type Code';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Enter the Chicken Type Description';
                }
            }
        }
    }
}
