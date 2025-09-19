.class abstract Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
.super Lcom/yanhua/femv2/ui/dlg/BasicDlg;
.source "SimpleDlg.java"


# instance fields
.field protected mBtnIndex:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mBtnTitles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mMessage:Ljava/lang/String;

.field protected mMsgView:Landroid/widget/TextView;

.field protected mTitle:Ljava/lang/String;

.field protected mTitleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;)V

    const-string p1, ""

    .line 18
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mTitle:Ljava/lang/String;

    .line 20
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mMessage:Ljava/lang/String;

    .line 22
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mBtnTitles:Ljava/util/ArrayList;

    .line 24
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mBtnIndex:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;I)V

    const-string p1, ""

    .line 18
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mTitle:Ljava/lang/String;

    .line 20
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mMessage:Ljava/lang/String;

    .line 22
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mBtnTitles:Ljava/util/ArrayList;

    .line 24
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mBtnIndex:Ljava/util/ArrayList;

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const-string p1, ""

    .line 18
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mTitle:Ljava/lang/String;

    .line 20
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mMessage:Ljava/lang/String;

    .line 22
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mBtnTitles:Ljava/util/ArrayList;

    .line 24
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mBtnIndex:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 1

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mMessage:Ljava/lang/String;

    .line 48
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mMsgView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/SimpleDlg;
    .locals 1

    .line 41
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mTitle:Ljava/lang/String;

    .line 42
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mTitleView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/SimpleDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p0
.end method
