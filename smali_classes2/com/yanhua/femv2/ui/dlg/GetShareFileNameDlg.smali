.class public Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;
.super Lcom/yanhua/femv2/ui/dlg/InputDlg;
.source "GetShareFileNameDlg.java"


# instance fields
.field private dialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->dialog:Landroid/app/Dialog;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->dialog:Landroid/app/Dialog;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZZLandroid/content/DialogInterface$OnClickListener;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZZ",
            "Landroid/content/DialogInterface$OnClickListener;",
            ")V"
        }
    .end annotation

    move-object v8, p0

    move-object v2, p1

    move-object v0, p2

    move-object v1, p3

    move-object/from16 v7, p8

    .line 39
    invoke-direct {p0, p1, p2, p3, v7}, Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 v0, 0x0

    .line 22
    iput-object v0, v8, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->dialog:Landroid/app/Dialog;

    .line 40
    iget-object v9, v8, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->okBtn:Landroid/widget/TextView;

    new-instance v10, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;

    move-object v0, v10

    move-object v1, p0

    move/from16 v3, p6

    move-object/from16 v4, p5

    move/from16 v5, p7

    move-object v6, p4

    invoke-direct/range {v0 .. v7}, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;Landroid/content/Context;ZLjava/util/List;ZLjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p1, 0x0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->dialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;)Landroid/app/Dialog;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->dialog:Landroid/app/Dialog;

    return-object p1
.end method


# virtual methods
.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 90
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->getInputStr()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
