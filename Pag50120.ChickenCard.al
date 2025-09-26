namespace ALProject.ALProject;

page 50120 "Chicken Card"
{
    ApplicationArea = All;
    Caption = 'Chicken Card';
    PageType = Card;
    SourceTable = Chicken;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'This is the Chicken Description or Name';
                }
                field("Chicken Type Code"; Rec."Chicken Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'This is the Chicken Type Code';
                }
                field("Chicken Type Description"; Rec."Chicken Type Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'This is the Chicken Type Description';
                }
                field("Number of Eggs Produced"; Rec."Number of Eggs Produced")
                {
                    ApplicationArea = All;
                    ToolTip = 'The total number of eggs produced by this chicken.';
                }

                field("Customer"; Rec."Customer No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Customer';
                }
                field("Location"; Rec.Location)
                {
                    ApplicationArea = All;
                    ToolTip = 'Location';
                    Editable = false;
                }
            }
        }
    }
}
