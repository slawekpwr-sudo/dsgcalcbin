.class public Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;
.super Lcom/yanhua/femv2/ui/dlg/Input2Dlg;
.source "HexAddrSelectDlg.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/HexKeyboard$IHexKeyboardCallback;


# instance fields
.field private mMaxAddr:Ljava/lang/String;

.field private mMaxLen:I

.field private mMinAddr:Ljava/lang/String;

.field private mMinLen:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZLandroid/content/DialogInterface$OnClickListener;)V
    .locals 10

    move-object v9, p0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p9

    move-object/from16 v8, p10

    .line 54
    invoke-direct/range {v0 .. v8}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)V

    move-object v0, p5

    .line 55
    iput-object v0, v9, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMinAddr:Ljava/lang/String;

    move-object/from16 v0, p6

    .line 56
    iput-object v0, v9, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMaxAddr:Ljava/lang/String;

    move/from16 v0, p7

    .line 57
    iput v0, v9, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMinLen:I

    move/from16 v0, p8

    .line 58
    iput v0, v9, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMaxLen:I

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method private isLenOK(Ljava/lang/String;II)Z
    .locals 1

    .line 99
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p3, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lt p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isValueOK(Ljava/lang/String;II)Z
    .locals 1

    .line 105
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result v0

    if-lt v0, p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result p1

    if-gt p1, p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public dismiss()V
    .locals 0

    .line 63
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->dismiss()V

    .line 64
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->hiddenKeyboard()V

    return-void
.end method

.method protected okTap()V
    .locals 4

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mFirstEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 70
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mSecondEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 72
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 77
    :cond_0
    iget v2, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMinLen:I

    iget v3, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMaxLen:I

    invoke-direct {p0, v0, v2, v3}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->isLenOK(Ljava/lang/String;II)Z

    move-result v2

    if-eqz v2, :cond_5

    iget v2, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMinLen:I

    iget v3, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMaxLen:I

    invoke-direct {p0, v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->isLenOK(Ljava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 82
    :cond_1
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMinAddr:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMaxAddr:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0, v0, v2, v3}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->isValueOK(Ljava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_2

    .line 83
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f100507

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 86
    :cond_2
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMinAddr:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mMaxAddr:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0, v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->isValueOK(Ljava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_3

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f100152

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 90
    :cond_3
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->string2int(Ljava/lang/String;)I

    move-result v1

    if-lt v0, v1, :cond_4

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f10014f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 94
    :cond_4
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/Input2Dlg;->okTap()V

    return-void

    .line 78
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f1001cb

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 73
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f100157

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onKeyEvent(II)V
    .locals 2

    .line 120
    const-class p1, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected string2int(Ljava/lang/String;)I
    .locals 0

    .line 110
    :try_start_0
    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p1

    .line 111
    invoke-static {p1}, Lcom/yanhua/femv2/utils/Utility;->bs2int([B)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 113
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method
