.class public Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;
.super Lcom/yanhua/femv2/ui/dlg/FileDlg;
.source "FileSaveDialog.java"


# instance fields
.field private mAdapter:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/FileDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 7

    .line 35
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileDlg;->init(Landroid/content/Context;)V

    const/16 v0, 0x100

    .line 36
    iput v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;->mType:I

    .line 37
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7f0c00a0

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 43
    iput-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;->mRelativePath:Ljava/lang/String;

    .line 97
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;->setContentView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 98
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;->setCancelable(Z)V

    .line 99
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "window"

    .line 102
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 103
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    if-nez p1, :cond_1

    return-void

    .line 106
    :cond_1
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 108
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v2, -0x1

    .line 109
    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 110
    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    mul-double v3, v3, v5

    double-to-int v3, v3

    iput v3, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 111
    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 112
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v1, v1

    const-wide v3, 0x3fee666666666666L    # 0.95

    mul-double v1, v1, v3

    double-to-int v1, v1

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 113
    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method
