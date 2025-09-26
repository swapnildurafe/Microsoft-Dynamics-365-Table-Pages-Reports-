table 50125 "Egg Production Line"
{
    Caption = 'Egg Production Line';
    DataClassification = CustomerContent;
    DrillDownPageId = "Egg Production Line List";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Chicken No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Chicken;
            Caption = 'Chicken No.';
        }
        field(4; "Egg Production Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Egg Production Date';
        }
        field(5; "Egg Type Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Egg Type";
            Caption = 'Egg Type Code';
        }
        field(6; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 2 : 0;
        }
        field(7; "Chicken Description"; Text[100])
        {
            CalcFormula = Lookup(Chicken.Description WHERE(No = FIELD("Chicken No.")));
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Chicken Description';
        }
        field(8; "Egg Type Description "; Text[100])
        {
            CalcFormula = Lookup("Egg Type".Description WHERE(Code = FIELD("Egg Type Code")));
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Egg Type Description ';
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
