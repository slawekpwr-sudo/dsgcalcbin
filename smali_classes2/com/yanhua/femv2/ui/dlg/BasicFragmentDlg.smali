.class public Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;
.super Landroid/support/v4/app/DialogFragment;
.source "BasicFragmentDlg.java"


# static fields
.field protected static final DEF_THEME_RES_ID:I = 0x7f1100cb


# instance fields
.field protected mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

.field protected mContext:Landroid/content/Context;

.field protected mId:J

.field protected mSelectedIndex:I

.field protected mType:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/support/v4/app/DialogFragment;-><init>()V

    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 1

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;->mContext:Landroid/content/Context;

    .line 23
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;->mContext:Landroid/content/Context;

    instance-of v0, p1, Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    if-eqz v0, :cond_0

    .line 24
    check-cast p1, Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicFragmentDlg;->mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    :cond_0
    return-void
.end method
