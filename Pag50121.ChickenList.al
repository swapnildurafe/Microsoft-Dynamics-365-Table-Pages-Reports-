namespace ALProject.ALProject;

page 50121 "Chicken List"
{
    ApplicationArea = All;
    Caption = 'Chicken List';
    PageType = List;
    SourceTable = Chicken;
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Chicken Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(No; Rec.No)
                {
                    ToolTip = 'This is the Chicken o.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'This is the Chicken Description or Name';
                }
                field("Chicken Type Code"; Rec."Chicken Type Code")
                {
                    ToolTip = 'This is the Chicken Type Code';
                }
                field("Number of Eggs Produced"; Rec."Number of Eggs Produced")
                {
                    ToolTip = 'The total number of eggs produced by this chicken.';
                }
            }
        }
    }
}
