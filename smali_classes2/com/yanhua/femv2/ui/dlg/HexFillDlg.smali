.class public Lcom/yanhua/femv2/ui/dlg/HexFillDlg;
.super Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;
.source "HexFillDlg.java"


# static fields
.field public static final FILE_FILL_SGM_INDEX:I = 0x1

.field public static final LOOP_FILL_SGM_INDEX:I


# instance fields
.field private currentSegmentIndex:I

.field private filePath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)V
    .locals 13

    move-object v11, p0

    move-object/from16 v12, p9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p10

    move-object/from16 v10, p11

    .line 48
    invoke-direct/range {v0 .. v10}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZLandroid/content/DialogInterface$OnClickListener;)V

    const/4 v0, 0x0

    .line 27
    iput v0, v11, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    .line 50
    iput-object v12, v11, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->filePath:Ljava/lang/String;

    .line 51
    invoke-static/range {p9 .. p9}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 52
    invoke-virtual {p0, v12}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->setFileName(Ljava/lang/String;)V

    .line 53
    iget v1, v11, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    const/4 v2, 0x1

    if-eq v2, v1, :cond_0

    .line 54
    iput v2, v11, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    const v1, 0x7f090405

    .line 55
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    .line 56
    iget v2, v11, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    invoke-virtual {v1, v2}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setSelectedIndex(I)V

    const v1, 0x7f090150

    .line 57
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09024a

    .line 58
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;I)I
    .locals 0

    .line 23
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    return p1
.end method


# virtual methods
.method public getFilePath()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public getFillData()Ljava/lang/String;
    .locals 1

    const v0, 0x7f090249

    .line 146
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFillingType()I
    .locals 1

    .line 149
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    return v0
.end method

.method protected init()V
    .locals 2

    .line 65
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->init()V

    const v0, 0x7f090249

    .line 67
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const v0, 0x7f090154

    .line 68
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090149

    .line 78
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090405

    .line 79
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;

    .line 80
    iget v1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    invoke-virtual {v0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setSelectedIndex(I)V

    .line 81
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;)V

    invoke-virtual {v0, v1}, Lcn/carbs/android/segmentcontrolview/library/SegmentControlView;->setOnSegmentChangedListener(Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;)V

    return-void
.end method

.method protected okTap()V
    .locals 6

    .line 104
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->currentSegmentIndex:I

    if-nez v0, :cond_1

    const v0, 0x7f090249

    .line 105
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    if-lez v0, :cond_4

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f1003cf

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x1

    if-ne v1, v0, :cond_4

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->filePath:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f100404

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 115
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mFirstEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 117
    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mSecondEditText:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 118
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->string2int(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->string2int(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v2, v0

    add-int/2addr v2, v1

    int-to-long v0, v2

    cmp-long v2, v4, v0

    if-eqz v2, :cond_4

    .line 119
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f10010e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 125
    :cond_4
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/HexAddrSelectDlg;->okTap()V

    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .locals 3

    .line 134
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 135
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 137
    :goto_0
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->filePath:Ljava/lang/String;

    const p1, 0x7f09015d

    .line 138
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v0, "\u8bf7\u9009\u62e9\u586b\u5145\u6587\u4ef6"

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
