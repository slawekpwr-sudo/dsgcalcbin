.class public abstract Lcom/yanhua/femv2/ui/dlg/BasicDlg;
.super Landroid/app/Dialog;
.source "BasicDlg.java"


# static fields
.field protected static final DEF_THEME_RES_ID:I = 0x7f1100cb

.field public static final DLG_BTN_INDEX_0:I = 0x0

.field public static final DLG_BTN_INDEX_1:I = 0x1

.field public static final DLG_BTN_INDEX_2:I = 0x2

.field public static final DLG_BTN_INDEX_CANCEL:I = 0x1

.field public static final DLG_BTN_INDEX_OK:I = 0x0

.field public static final DLG_TYPE_ALERT:I = 0x0

.field public static final DLG_TYPE_DEV_CONN_TYPE:I = 0x101

.field public static final DLG_TYPE_FILE_DEV:I = 0x100

.field public static final DLG_TYPE_FILE_SAVE:I = 0x30

.field public static final DLG_TYPE_FILE_SELECT:I = 0x31

.field public static final DLG_TYPE_LOAD:I = 0x20

.field public static final DLG_TYPE_MORE:I = 0x12

.field public static final DLG_TYPE_THREE:I = 0x11

.field public static final DLG_TYPE_YES_NO:I = 0x10


# instance fields
.field protected mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

.field protected mContext:Landroid/content/Context;

.field protected mId:J

.field protected mSelectedIndex:I

.field protected mType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f1100cb

    .line 37
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 42
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->init(Landroid/content/Context;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 47
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->init(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 1

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mContext:Landroid/content/Context;

    .line 52
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mContext:Landroid/content/Context;

    instance-of v0, p1, Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    if-eqz v0, :cond_0

    .line 53
    check-cast p1, Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    :cond_0
    return-void
.end method

.method protected varargs onBtnTap(I[Ljava/lang/String;)V
    .locals 6

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    if-eqz v0, :cond_0

    .line 62
    iget-wide v1, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mId:J

    iget v3, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mType:I

    move v4, p1

    move-object v5, p2

    invoke-interface/range {v0 .. v5}, Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;->dlgTapBtn(JII[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected varargs onBtnTap(JII[Ljava/lang/String;)V
    .locals 6

    .line 57
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    if-eqz v0, :cond_0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move-object v5, p5

    .line 58
    invoke-interface/range {v0 .. v5}, Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;->dlgTapBtn(JII[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected varargs onBtnTap([Ljava/lang/String;)V
    .locals 6

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    if-eqz v0, :cond_0

    .line 66
    iget-wide v1, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mId:J

    iget v3, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mType:I

    iget v4, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mSelectedIndex:I

    move-object v5, p1

    invoke-interface/range {v0 .. v5}, Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;->dlgTapBtn(JII[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mCallback:Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 73
    iput-wide p1, p0, Lcom/yanhua/femv2/ui/dlg/BasicDlg;->mId:J

    return-void
.end method
