table 81005 "Sales Staging Line"
{
    Caption = 'Sales Staging Line';
    DataClassification = CustomerContent;

    fields
    {
        // =========================
        // KEYS
        // =========================
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            Editable = false;
        }

        field(2; "Document No."; Code[20])
        {
        }

        field(3; "Line No."; Integer) { }

        // =========================
        // TYPE & ITEM
        // =========================
        field(10; Type; Enum "Sales Line Type")
        {
            InitValue = Item;
        }

        field(11; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation =
                if (Type = const(Item)) Item."No."
            else
            if (Type = const("G/L Account")) "G/L Account"."No.";

            trigger OnValidate()
            begin
                ClearLine();
                case Type of
                    Type::Item:
                        LoadItemDefaults();
                end;
            end;
        }

        // =========================
        // DESCRIPTION
        // =========================
        field(20; Description; Text[100]) { }
        field(21; "Description 2"; Text[100]) { }

        // =========================
        // QUANTITY
        // =========================
        field(30; Quantity; Decimal)
        {
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                if Quantity < 0 then
                    Error('Quantity cannot be negative.');

                RecalculateAmounts();
            end;
        }

        field(31; "Unit of Measure Code"; Code[10])
        {
            TableRelation = "Unit of Measure".Code;

            trigger OnValidate()
            begin
                RecalculateAmounts();
            end;
        }

        // =========================
        // PRICING
        // =========================
        field(40; "Unit Price"; Decimal)
        {
            trigger OnValidate()
            begin
                RecalculateAmounts();
            end;
        }

        field(41; "Line Discount %"; Decimal)
        {
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                RecalculateAmounts();
            end;
        }

        field(42; "Line Amount"; Decimal)
        {
            Editable = false;
        }

        // =========================
        // VAT / TAX
        // =========================
        field(50; "VAT Prod. Posting Group"; Code[20])
        {
            TableRelation = "VAT Product Posting Group".Code;
        }

        field(51; "VAT %"; Decimal)
        {
            Editable = false;
        }

        field(52; "VAT Base Amount"; Decimal)
        {
            Editable = false;
        }

        field(53; "VAT Amount"; Decimal)
        {
            Editable = false;
        }

        // =========================
        // POSTING
        // =========================
        field(60; "Gen. Prod. Posting Group"; Code[20])
        {
            TableRelation = "Gen. Product Posting Group".Code;
        }

        field(61; "Inventory Posting Group"; Code[20])
        {
            TableRelation = "Inventory Posting Group".Code;
        }

        // =========================
        // SYSTEM
        // =========================
        field(90; "Created Date-Time"; DateTime)
        {
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Document Type", "Document No.", "Line No.") { Clustered = true; }
    }

    trigger OnInsert()
    begin
        "Created Date-Time" := CurrentDateTime;
    end;

    // =========================
    // LOCAL PROCEDURES
    // =========================

    local procedure LoadItemDefaults()
    var
        Item: Record Item;
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        Item.Get("No.");

        Description := Item.Description;
        "Description 2" := Item."Description 2";
        "Unit of Measure Code" := Item."Base Unit of Measure";

        "Unit Price" := Item."Unit Price";

        "Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";
        "Inventory Posting Group" := Item."Inventory Posting Group";
        "VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";

        CalculateVATPercent();

        RecalculateAmounts();
    end;

    local procedure RecalculateAmounts()
    var
        LineDiscAmount: Decimal;
    begin
        LineDiscAmount := ("Unit Price" * Quantity) * ("Line Discount %" / 100);

        "Line Amount" := ("Unit Price" * Quantity) - LineDiscAmount;

        CalculateVAT();
    end;

    local procedure CalculateVAT()
    begin
        "VAT Base Amount" := "Line Amount";
        "VAT Amount" := "VAT Base Amount" * ("VAT %" / 100);
    end;

    local procedure CalculateVATPercent()
    var
        VATSetup: Record "VAT Posting Setup";
        Header: Record "Sales Staging Header";
    begin
        Header.Get(Rec."Document Type", Rec."Document No.");

        if VATSetup.Get(
            Header."VAT Bus. Posting Group",
            "VAT Prod. Posting Group")
        then
            "VAT %" := VATSetup."VAT %"
        else
            "VAT %" := 0;
    end;

    local procedure ClearLine()
    begin
        Description := '';
        "Description 2" := '';
        Quantity := 0;
        "Unit Price" := 0;
        "Line Discount %" := 0;
        "Line Amount" := 0;
        "VAT %" := 0;
        "VAT Amount" := 0;
        "VAT Base Amount" := 0;
    end;
}
