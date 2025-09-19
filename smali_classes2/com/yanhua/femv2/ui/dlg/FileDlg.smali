.class public Lcom/yanhua/femv2/ui/dlg/FileDlg;
.super Lcom/yanhua/femv2/ui/dlg/BasicDlg;
.source "FileDlg.java"


# instance fields
.field protected mDirItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field protected mDirListLayout:Landroid/widget/LinearLayout;

.field protected mLayoutInflater:Landroid/view/LayoutInflater;

.field protected mRelativePath:Ljava/lang/String;

.field protected mRootPath:Ljava/lang/String;

.field protected mTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->init(Landroid/content/Context;)V

    .line 39
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileDlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileDlg;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 40
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileDlg;->mDirItems:Ljava/util/ArrayList;

    return-void
.end method
