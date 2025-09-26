namespace ALProject.ALProject;

page 50128 "Egg Production List"
{
    ApplicationArea = All;
    Caption = 'Egg Production List';
    PageType = List;
    SourceTable = "Egg Production Header";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Egg Production Document";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the value of the Document Date field.', Comment = '%';
                }
            }
        }
    }
}
