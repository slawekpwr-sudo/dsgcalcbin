.class public Lcom/yanhua/femv2/adapter/HexAdapter;
.super Landroid/widget/BaseAdapter;
.source "HexAdapter.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;,
        Lcom/yanhua/femv2/adapter/HexAdapter$Holder;
    }
.end annotation


# static fields
.field public static final ORIENTATION_DOWN:I = 0x3

.field public static final ORIENTATION_LEFT:I = 0x0

.field public static final ORIENTATION_RIGHT:I = 0x1

.field public static final ORIENTATION_UP:I = 0x2

.field public static final TAG:Ljava/lang/String;


# instance fields
.field private currentSelPos:I

.field private mCallback:Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;

.field private mContext:Landroid/content/Context;

.field private mEditEnable:Z

.field private mNodeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Lcom/yanhua/femv2/adapter/HexAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/adapter/HexAdapter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mEditEnable:Z

    .line 56
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mContext:Landroid/content/Context;

    const/4 p1, -0x1

    .line 57
    iput p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->currentSelPos:I

    if-eqz p2, :cond_0

    .line 59
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    :cond_0
    const/4 p1, 0x0

    .line 60
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mCallback:Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;

    .line 61
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mContext:Landroid/content/Context;

    instance-of p2, p1, Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;

    if-eqz p2, :cond_1

    .line 62
    check-cast p1, Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mCallback:Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;

    :cond_1
    return-void
.end method

.method private updateFocusPos(IIZ)V
    .locals 1

    if-eqz p3, :cond_1

    .line 372
    invoke-static {p2}, Lcom/yanhua/femv2/utils/Util;->hexRawIndex2validateIndex(I)I

    move-result p2

    if-gez p2, :cond_0

    return-void

    .line 375
    :cond_0
    iget-boolean p3, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mEditEnable:Z

    if-nez p3, :cond_1

    return-void

    .line 379
    :cond_1
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object p3

    .line 380
    invoke-virtual {p3}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v0

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    if-gt v0, p2, :cond_2

    return-void

    .line 382
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->releaseCursor()V

    .line 383
    invoke-virtual {p3, p2}, Lcom/yanhua/femv2/device/mode/HexMode;->setCursorPosition(I)V

    .line 384
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->notifyDataSetChanged()V

    .line 385
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mCallback:Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;

    if-eqz p3, :cond_3

    .line 386
    invoke-interface {p3, p1, p2}, Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;->onDataFocus(II)V

    :cond_3
    mul-int/lit8 p1, p1, 0x20

    add-int/2addr p1, p2

    .line 387
    iput p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->currentSelPos:I

    .line 388
    sget-object p1, Lcom/yanhua/femv2/adapter/HexAdapter;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "currentSelPos:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->currentSelPos:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public applyModify()V
    .locals 3

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/device/mode/HexMode;

    .line 91
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/HexMode;->hasModified()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 92
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/HexMode;->aplayModify()V

    goto :goto_0

    .line 94
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->clearSelect()V

    :cond_3
    :goto_1
    return-void
.end method

.method public clearData()V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 236
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 237
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public clearSelect()V
    .locals 3

    .line 223
    sget-object v0, Lcom/yanhua/femv2/adapter/HexAdapter;->TAG:Ljava/lang/String;

    const-string v1, "clearSelect"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 226
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 227
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/device/mode/HexMode;

    const/4 v2, -0x1

    .line 228
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectStart(I)V

    .line 229
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 231
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->notifyDataSetChanged()V

    :cond_2
    :goto_1
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getCurrentSelPos()I
    .locals 1

    .line 318
    iget v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->currentSelPos:I

    return v0
.end method

.method public getDatas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/HexMode;

    :goto_0
    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public declared-synchronized getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 17

    move-object/from16 v1, p0

    monitor-enter p0

    if-nez p2, :cond_0

    .line 124
    :try_start_0
    iget-object v0, v1, Lcom/yanhua/femv2/adapter/HexAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c00c5

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 125
    new-instance v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;

    invoke-direct {v2}, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;-><init>()V

    const v3, 0x7f09004e

    .line 126
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->address:Landroid/widget/TextView;

    .line 127
    iget-object v3, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->address:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-static {}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getAddrViewWidth()I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    const v3, 0x7f0900f1

    .line 128
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/ui/SimpleEditor;

    iput-object v3, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    .line 129
    iget-object v3, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    invoke-virtual {v3, v1}, Lcom/yanhua/femv2/ui/SimpleEditor;->setCallback(Lcom/yanhua/femv2/ui/SimpleEditor$ISimpleEditorCallback;)V

    const v3, 0x7f090060

    .line 130
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    iput-object v3, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->ascii:Landroid/widget/EditText;

    .line 131
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    move-object/from16 v0, p2

    .line 133
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;

    .line 134
    invoke-virtual/range {p0 .. p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object v3

    .line 135
    iget-object v4, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    invoke-virtual {v4}, Lcom/yanhua/femv2/ui/SimpleEditor;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    invoke-static {}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getHexColumnWidth()I

    move-result v5

    const/4 v6, 0x5

    invoke-static {v6}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v6

    add-int/2addr v5, v6

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 136
    iget-object v4, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/yanhua/femv2/ui/SimpleEditor;->setTag(Ljava/lang/Object;)V

    .line 137
    iget-object v4, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/yanhua/femv2/ui/SimpleEditor;->setEditable(Z)V

    .line 138
    iget-object v4, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lcom/yanhua/femv2/ui/SimpleEditor;->setInputType(I)V

    move/from16 v4, p1

    .line 139
    iput v4, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->position:I

    .line 140
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getaddressInt()I

    move-result v4

    invoke-static {v4}, Lcom/yanhua/femv2/utils/Utility;->int2Byte(I)[B

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v4

    .line 141
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x2

    .line 142
    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 143
    iget-object v8, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->address:Landroid/widget/TextView;

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v4

    .line 146
    invoke-static {v4, v6}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v4

    .line 147
    invoke-virtual {v3, v4}, Lcom/yanhua/femv2/device/mode/HexMode;->setData(Ljava/lang/String;)V

    .line 149
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getData()Ljava/lang/String;

    move-result-object v4

    .line 150
    invoke-static {v4}, Lcom/yanhua/femv2/utils/HexParse;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 151
    iget-object v9, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->ascii:Landroid/widget/EditText;

    invoke-virtual {v9, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v8, "(.{4})"

    const-string v9, "$1 "

    .line 154
    invoke-virtual {v4, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v8, 0x10

    .line 155
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v9

    array-length v9, v9

    if-ne v8, v9, :cond_1

    .line 156
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-virtual {v4, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 157
    :cond_1
    iget-object v8, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    invoke-virtual {v8, v4}, Lcom/yanhua/femv2/ui/SimpleEditor;->setText(Ljava/lang/CharSequence;)V

    .line 158
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getIsChange()Ljava/util/Map;

    move-result-object v4

    .line 159
    iget-object v8, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->editor:Lcom/yanhua/femv2/ui/SimpleEditor;

    invoke-virtual {v8}, Lcom/yanhua/femv2/ui/SimpleEditor;->getEditableText()Landroid/text/Editable;

    move-result-object v8

    .line 160
    iget-object v2, v2, Lcom/yanhua/femv2/adapter/HexAdapter$Holder;->ascii:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getEditableText()Landroid/text/Editable;

    move-result-object v2

    .line 161
    new-instance v9, Landroid/text/style/ForegroundColorSpan;

    const v10, -0xffff01

    invoke-direct {v9, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 162
    new-instance v11, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v11, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 163
    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v12, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 164
    new-instance v13, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v13, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 165
    new-instance v14, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v14, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 166
    new-instance v15, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v15, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 167
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v5, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 168
    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v7, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 169
    invoke-interface {v8}, Landroid/text/Editable;->clearSpans()V

    .line 170
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v10

    if-ltz v10, :cond_2

    .line 171
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v10

    const/4 v6, 0x4

    invoke-static {v10, v6}, Ljava/lang/Math;->min(II)I

    move-result v10

    move-object/from16 v16, v0

    const/16 v0, 0x21

    const/4 v6, 0x0

    invoke-interface {v8, v9, v6, v10, v0}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1

    :cond_2
    move-object/from16 v16, v0

    .line 172
    :goto_1
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v6, 0xe

    const/16 v9, 0xa

    if-lt v0, v9, :cond_3

    .line 173
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v10, 0x21

    invoke-interface {v8, v11, v9, v0, v10}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 174
    :cond_3
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v10, 0x14

    if-lt v0, v10, :cond_4

    .line 175
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v11, 0x18

    invoke-static {v0, v11}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v11, 0x21

    invoke-interface {v8, v12, v10, v0, v11}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 176
    :cond_4
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v10, 0x1e

    if-lt v0, v10, :cond_5

    .line 177
    invoke-interface {v8}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v11, 0x22

    invoke-static {v0, v11}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v11, 0x21

    invoke-interface {v8, v13, v10, v0, v11}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 179
    :cond_5
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    if-ltz v0, :cond_6

    .line 180
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    const/4 v10, 0x2

    invoke-static {v0, v10}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v10, 0x0

    const/16 v11, 0x21

    invoke-interface {v2, v14, v10, v0, v11}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 181
    :cond_6
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    const/4 v10, 0x4

    if-lt v0, v10, :cond_7

    .line 182
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    const/4 v11, 0x6

    invoke-static {v0, v11}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v11, 0x21

    invoke-interface {v2, v15, v10, v0, v11}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 183
    :cond_7
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v10, 0x8

    if-lt v0, v10, :cond_8

    .line 184
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v9, 0x21

    invoke-interface {v2, v5, v10, v0, v9}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 185
    :cond_8
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v5, 0xc

    if-lt v0, v5, :cond_9

    .line 186
    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v6, 0x21

    invoke-interface {v2, v7, v5, v0, v6}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 188
    :cond_9
    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 189
    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_a

    .line 191
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    const/high16 v9, -0x10000

    invoke-direct {v6, v9}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 192
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v10

    add-int/2addr v10, v7

    const/16 v7, 0x21

    invoke-interface {v8, v6, v9, v10, v7}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 193
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v5}, Lcom/yanhua/femv2/utils/Util;->hexIndex2pos(I)I

    move-result v5

    add-int/lit8 v9, v5, 0x1

    .line 194
    invoke-interface {v2, v6, v5, v9, v7}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2

    .line 198
    :cond_b
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getSelectStart()I

    move-result v0

    .line 199
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getSelectEnd()I

    move-result v2

    const/4 v4, -0x1

    if-le v0, v4, :cond_c

    if-gt v0, v2, :cond_c

    .line 202
    new-instance v5, Landroid/text/style/BackgroundColorSpan;

    const v6, -0x777778

    invoke-direct {v5, v6}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    const/4 v6, 0x1

    add-int/2addr v2, v6

    const/16 v6, 0x21

    .line 203
    invoke-interface {v8, v5, v0, v2, v6}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 207
    :cond_c
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getCursorPosition()I

    move-result v0

    if-le v0, v4, :cond_d

    .line 208
    new-instance v0, Landroid/text/style/BackgroundColorSpan;

    const v2, -0xff0100

    invoke-direct {v0, v2}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    .line 209
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->getCursorPosition()I

    move-result v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x21

    .line 210
    invoke-interface {v8, v0, v2, v3, v4}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    :cond_d
    monitor-exit p0

    return-object v16

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public hasData()Z
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasModified()Z
    .locals 4

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/device/mode/HexMode;

    .line 82
    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/HexMode;->hasModified()Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method public releaseCursor()V
    .locals 2

    .line 217
    :try_start_0
    iget v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->currentSelPos:I

    div-int/lit8 v0, v0, 0x20

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/HexMode;->setCursorPosition(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 219
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public replaceData([BZII)V
    .locals 8

    if-eqz p1, :cond_a

    if-le p3, p4, :cond_0

    goto/16 :goto_9

    :cond_0
    if-nez p2, :cond_1

    .line 412
    array-length v0, p1

    sub-int v1, p4, p3

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    if-eq v0, v1, :cond_1

    return-void

    .line 414
    :cond_1
    div-int/lit8 v0, p3, 0x20

    .line 415
    div-int/lit8 v1, p4, 0x20

    .line 416
    rem-int/lit8 p3, p3, 0x20

    div-int/lit8 p3, p3, 0x2

    .line 417
    rem-int/lit8 p4, p4, 0x20

    div-int/lit8 p4, p4, 0x2

    .line 419
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object v2

    const/4 v3, 0x0

    if-ne v0, v1, :cond_3

    const/4 v1, 0x0

    :goto_0
    if-gt p3, p4, :cond_a

    .line 423
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v4

    array-length v4, v4

    if-ge p3, v4, :cond_a

    if-eqz p2, :cond_2

    .line 424
    array-length v4, p1

    rem-int v4, v1, v4

    goto :goto_1

    :cond_2
    move v4, v1

    :goto_1
    aget-byte v4, p1, v4

    mul-int/lit8 v5, p3, 0x2

    shr-int/lit8 v6, v4, 0x4

    and-int/lit8 v6, v6, 0xf

    int-to-byte v6, v6

    .line 425
    invoke-virtual {p0, v0, v5, v6, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v5, v5, 0x1

    .line 426
    invoke-virtual {p0, v0, v5, v4, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    .line 432
    :goto_2
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v5

    array-length v5, v5

    if-ge p3, v5, :cond_5

    if-eqz p2, :cond_4

    .line 433
    array-length v5, p1

    rem-int v5, v4, v5

    goto :goto_3

    :cond_4
    move v5, v4

    :goto_3
    aget-byte v5, p1, v5

    mul-int/lit8 v6, p3, 0x2

    shr-int/lit8 v7, v5, 0x4

    and-int/lit8 v7, v7, 0xf

    int-to-byte v7, v7

    .line 434
    invoke-virtual {p0, v0, v6, v7, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v6, v6, 0x1

    .line 435
    invoke-virtual {p0, v0, v6, v5, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_5
    :goto_4
    add-int/lit8 v0, v0, 0x1

    if-ge v0, v1, :cond_8

    .line 440
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object p3

    const/4 v2, 0x0

    .line 441
    :goto_5
    invoke-virtual {p3}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v5

    array-length v5, v5

    if-ge v2, v5, :cond_7

    if-eqz p2, :cond_6

    .line 442
    array-length v5, p1

    rem-int v5, v4, v5

    goto :goto_6

    :cond_6
    move v5, v4

    :goto_6
    aget-byte v5, p1, v5

    mul-int/lit8 v6, v2, 0x2

    shr-int/lit8 v7, v5, 0x4

    and-int/lit8 v7, v7, 0xf

    int-to-byte v7, v7

    .line 443
    invoke-virtual {p0, v0, v6, v7, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v6, v6, 0x1

    .line 444
    invoke-virtual {p0, v0, v6, v5, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_7
    goto :goto_4

    .line 449
    :cond_8
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object p3

    const/4 v0, 0x0

    :goto_7
    if-gt v0, p4, :cond_a

    .line 450
    invoke-virtual {p3}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v2

    array-length v2, v2

    if-ge v0, v2, :cond_a

    if-eqz p2, :cond_9

    .line 451
    array-length v2, p1

    rem-int v2, v4, v2

    goto :goto_8

    :cond_9
    move v2, v4

    :goto_8
    aget-byte v2, p1, v2

    mul-int/lit8 v5, v0, 0x2

    shr-int/lit8 v6, v2, 0x4

    and-int/lit8 v6, v6, 0xf

    int-to-byte v6, v6

    .line 452
    invoke-virtual {p0, v1, v5, v6, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v5, v5, 0x1

    .line 453
    invoke-virtual {p0, v1, v5, v2, v3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateData(IIBZ)V

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_a
    :goto_9
    return-void
.end method

.method public selectIndex(II)V
    .locals 1

    const/4 v0, 0x1

    .line 392
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateFocusPos(IIZ)V

    return-void
.end method

.method public setCallback(Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mCallback:Lcom/yanhua/femv2/adapter/HexAdapter$IHexAdapterCallback;

    return-void
.end method

.method public setDatas(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;)V"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    goto :goto_0

    .line 72
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 73
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setEditEnable(Z)V
    .locals 0

    .line 98
    iput-boolean p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mEditEnable:Z

    return-void
.end method

.method public setFocusPos(III)V
    .locals 1

    if-eqz p3, :cond_3

    const/4 v0, 0x1

    if-eq p3, v0, :cond_2

    const/4 v0, 0x2

    if-eq p3, v0, :cond_1

    const/4 v0, 0x3

    if-eq p3, v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p1, :cond_9

    .line 296
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-lt p1, p3, :cond_4

    goto :goto_2

    :cond_4
    if-gez p2, :cond_6

    if-lez p1, :cond_5

    add-int/lit8 p1, p1, -0x1

    add-int/lit8 p2, p2, 0x20

    goto :goto_1

    :cond_5
    return-void

    :cond_6
    const/16 p3, 0x1f

    if-le p2, p3, :cond_8

    add-int/lit8 p1, p1, 0x1

    .line 307
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p1, p3, :cond_7

    add-int/lit8 p2, p2, -0x20

    goto :goto_1

    :cond_7
    return-void

    :cond_8
    :goto_1
    const/4 p3, 0x0

    .line 313
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/adapter/HexAdapter;->updateFocusPos(IIZ)V

    mul-int/lit8 p1, p1, 0x20

    add-int/2addr p1, p2

    .line 314
    iput p1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->currentSelPos:I

    :cond_9
    :goto_2
    return-void
.end method

.method public setSelectPreState(II)V
    .locals 1

    add-int/lit8 v0, p2, 0x1

    .line 324
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/HexAdapter;->getItem(I)Lcom/yanhua/femv2/device/mode/HexMode;

    move-result-object p1

    .line 326
    invoke-static {p2}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectStart(I)V

    .line 327
    invoke-static {v0}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    .line 328
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 330
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setSelectedBlock(II)V
    .locals 5

    .line 335
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->clearSelect()V

    .line 336
    div-int/lit8 v0, p1, 0x20

    .line 337
    div-int/lit8 v1, p2, 0x20

    .line 339
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/HexMode;

    rem-int/lit8 p1, p1, 0x20

    invoke-static {p1}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectStart(I)V

    const/4 p1, 0x1

    if-ne v0, v1, :cond_0

    .line 343
    rem-int/lit8 p2, p2, 0x20

    invoke-static {p2}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    .line 344
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-static {p2}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    goto/16 :goto_1

    :cond_0
    sub-int v2, v1, v0

    const/4 v3, 0x0

    if-ne p1, v2, :cond_1

    .line 347
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/HexMode;

    iget-object v4, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    .line 348
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v0

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    .line 347
    invoke-static {v0}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    .line 349
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectStart(I)V

    .line 350
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/HexMode;

    rem-int/lit8 p2, p2, 0x20

    invoke-static {p2}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    goto :goto_1

    .line 353
    :cond_1
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/HexMode;

    iget-object v4, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    .line 354
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v4

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x2

    .line 353
    invoke-static {v4}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    add-int/2addr v0, p1

    :goto_0
    if-ge v0, v1, :cond_2

    .line 356
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 357
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectStart(I)V

    .line 358
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/HexMode;

    iget-object v4, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    .line 359
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v4

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x2

    .line 358
    invoke-static {v4}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 362
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/HexMode;

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectStart(I)V

    .line 363
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/HexMode;

    rem-int/lit8 p2, p2, 0x20

    invoke-static {p2}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/device/mode/HexMode;->setSelectEnd(I)V

    .line 366
    :goto_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public updateData(IIBZ)V
    .locals 7

    .line 249
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/HexAdapter;->mNodeList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/HexMode;

    and-int/lit8 p3, p3, 0xf

    int-to-byte p3, p3

    .line 251
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/HexMode;->getOriginBytes()[B

    move-result-object v1

    div-int/lit8 v2, p2, 0x2

    aget-byte v1, v1, v2

    .line 252
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v3

    aget-byte v3, v3, v2

    .line 254
    rem-int/lit8 v4, p2, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-lez v4, :cond_1

    and-int/lit16 v3, v3, 0xf0

    int-to-byte v3, v3

    and-int/lit8 v1, v1, 0xf

    if-ne v1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    and-int/lit8 v3, v3, 0xf

    int-to-byte v3, v3

    shl-int/lit8 p3, p3, 0x4

    int-to-byte p3, p3

    and-int/lit16 p3, p3, 0xf0

    int-to-byte p3, p3

    and-int/lit16 v1, v1, 0xf0

    and-int/lit16 v4, p3, 0xf0

    if-ne v1, v4, :cond_0

    :goto_0
    or-int/2addr p3, v3

    int-to-byte p3, p3

    .line 265
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/HexMode;->getDataByte()[B

    move-result-object v1

    aput-byte p3, v1, v2

    .line 266
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/HexMode;->getIsChange()Ljava/util/Map;

    move-result-object p3

    .line 267
    invoke-static {p2}, Lcom/yanhua/femv2/utils/Util;->hexValidateIndex2RawIndex(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p4, :cond_2

    .line 269
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/HexAdapter;->notifyDataSetChanged()V

    .line 271
    :try_start_0
    invoke-virtual {p0, p1, p2, v6}, Lcom/yanhua/femv2/adapter/HexAdapter;->setFocusPos(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 273
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method
