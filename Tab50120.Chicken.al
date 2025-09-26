table 50120 Chicken
{
    Caption = 'Chicken';
    DataClassification = CustomerContent;

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No';
        }
        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Chicken Type Code"; Code[20])
        {

            DataClassification = CustomerContent;
            TableRelation = "Chicken Type";
            Caption = 'Chicken Type Code';

            trigger OnValidate()
            begin
                CalcFields("Chicken Type Description")
            end;
        }
        field(4; Picture; MediaSet)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
        }
        field(5; "Last Date Modified"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(6; "Chicken Type Description"; Text[100])
        {
            // DataClassification = CustomerContent;
            Caption = 'Chicken Type Description';
            FieldClass = FlowField;
            CalcFormula = lookup("Chicken Type".Description where("Code" = field("Chicken Type Code")));
            Editable = false;
        }

        field(12; "Number of Eggs Produced"; Decimal)
        {
            Caption = 'Number of Eggs Produced';
            FieldClass = FlowField;
            CalcFormula = sum("Egg Production Line".Quantity
            where(
                "Chicken No." = field("No")
                , "Egg Production Date" = field("Date Filter")
                , "Egg Type Code" = field("Egg Type Filter")
            ));
            Editable = false;
        }

        field(13; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(14; "Egg Type Filter"; Code[20])
        {
            Caption = 'Egg Type Filter';
            FieldClass = FlowFilter;
            TableRelation = "Egg Type";
        }

        field(15; "Customer No"; Code[20])
        {
            TableRelation = Customer."No.";

            trigger OnValidate()
            var
                Cust: Record Customer;
            begin
                if Cust.Get("Customer No") then begin
                    "Location" := Cust."Location Code";
                end
            end;
        }

        field(16; "Location"; Text[100])
        {
            TableRelation = Location."Address";
        }
    }
    keys
    {
        key(PK; No)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Description, "Chicken Type Code") { }
        fieldgroup(Brick; Description, Picture) { }
    }

    // trigger OnDelete()

    // var
    //     EggProductionLine: Record "Egg Production Line";
    //     ChickenhasEggsErr: Label 'The Chicken %1 %2 has eggs, so you can''t delete it.'
    //                               , Comment = '%1 = Chicken No. ; %2 = Chicken Description';

    // begin
    //     Clear(EggProductionLine);
    //     EggProductionLine.SetRange("Chicken No.", Rec.No);
    //     if not EggProductionLine.IsEmpty() then
    //         Error(ChickenhasEggsErr, Rec.No, Rec.Description);
    // end;
}
