// 1. Table Extension (لإنشاء حقول الـ FlowField في جدول السطور)
tableextension 50100 "HDEV_TRANSFER_LINE_EXT" extends "Transfer Line"
{
    fields
    {
        field(50100; "HDEV_ITEM_NO_2"; Code[50])
        {
            Caption = 'Item No. 2 HDEV';
            FieldClass = FlowField;
            CalcFormula = Lookup(Item."No. 2" WHERE("No." = FIELD("Item No.")));
            Editable = false;
        }

        field(50101; "HDEV_Description_2"; Text[50])
        {
            Caption = 'Description 2 HDEV';
            FieldClass = FlowField;
            CalcFormula = Lookup(Item."Description 2" WHERE("No." = FIELD("Item No.")));
            Editable = false;
        }

        field(50102; "HDEV_Item_Category_Code"; Code[20])
        {
            Caption = 'Item Category Code HDEV';
            FieldClass = FlowField;
            CalcFormula = Lookup(Item."Item Category Code" WHERE("No." = FIELD("Item No.")));
            Editable = false;
        }
    }
}

// 2. Page Extension - Subform (تطبيق الخط العريض Bold والأسماء المخصصة للهوية)
pageextension 50100 "HDEV_TRANSFER_SUBFORM_EXT" extends "Transfer Order Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("HDEV_ITEM_NO_2"; Rec."HDEV_ITEM_NO_2")
            {
                ApplicationArea = All;
                Caption = 'Item No. 2 HDEV';
                Style = Strong; // يجعل الخط عريض وداكن (Bold)
                StyleExpr = true;
            }

            field("HDEV_Description_2"; Rec."HDEV_Description_2")
            {
                ApplicationArea = All;
                Caption = 'Description 2 HDEV';
                Style = Strong; // يجعل الخط عريض وداكن (Bold)
                StyleExpr = true;
            }

            field("HDEV_Item_Category_Code"; Rec."HDEV_Item_Category_Code")
            {
                ApplicationArea = All;
                Caption = 'Item Category Code HDEV';
                Style = Strong; // يجعل الخط عريض وداكن (Bold)
                StyleExpr = true;
            }
        }
    }
}

// 3. Report Extension (لتمرير الحقول إلى التقرير بنجاح)
reportextension 50100 "HDEV_TRANS_ORDER_RPT_EXT" extends "Transfer Order"
{
    dataset
    {
        add("Transfer Line")
        {
            column(HDEV_ITEM_NO_2_COL; "HDEV_ITEM_NO_2") { }
            column(HDEV_Description_2_COL; "HDEV_Description_2") { }
            column(HDEV_Item_Category_Code_COL; "HDEV_Item_Category_Code") { }
        }
    }
}