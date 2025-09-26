namespace ALProject.ALProject;

page 50101 "Egg Types"
{
    ApplicationArea = All;
    Caption = 'Egg Types';
    PageType = List;
    SourceTable = "Egg Type";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Enter the Egg Type Code';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Enter the Egg Type Description';
                }
            }
        }
    }
}