.class public Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;
.super Landroid/app/Dialog;
.source "PinCheckDlg.java"


# static fields
.field public static final CANCEL_POSITION:I = 0x0

.field public static final OK_POSITION:I = 0x1

.field public static final PIN_ERR:I = 0x1000

.field public static final PIN_OK:I


# instance fields
.field protected mClickListener:Landroid/content/DialogInterface$OnClickListener;

.field protected mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f1100cb

    .line 36
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 37
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mContext:Landroid/content/Context;

    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1, p1}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->init(Ljava/util/Map;Lcom/yanhua/femv2/xml/mode/PinConfig;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mContext:Landroid/content/Context;

    const/4 p1, 0x0

    .line 44
    invoke-virtual {p0, p1, p1}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->init(Ljava/util/Map;Lcom/yanhua/femv2/xml/mode/PinConfig;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/Map;Lcom/yanhua/femv2/xml/mode/PinConfig;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Byte;",
            ">;",
            "Lcom/yanhua/femv2/xml/mode/PinConfig;",
            "Landroid/content/DialogInterface$OnClickListener;",
            ")V"
        }
    .end annotation

    const v0, 0x7f1100cb

    .line 54
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mContext:Landroid/content/Context;

    .line 56
    iput-object p4, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 57
    invoke-virtual {p0, p2, p3}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->init(Ljava/util/Map;Lcom/yanhua/femv2/xml/mode/PinConfig;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 49
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mContext:Landroid/content/Context;

    const/4 p1, 0x0

    .line 50
    invoke-virtual {p0, p1, p1}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->init(Ljava/util/Map;Lcom/yanhua/femv2/xml/mode/PinConfig;)V

    return-void
.end method

.method private setPinStatus(Landroid/util/SparseArray;Landroid/util/SparseArray;Landroid/util/SparseArray;Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;Ljava/util/Map;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/widget/TextView;",
            ">;",
            "Landroid/util/SparseArray<",
            "Landroid/widget/TextView;",
            ">;",
            "Landroid/util/SparseArray<",
            "Landroid/view/View;",
            ">;",
            "Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Byte;",
            ">;)Z"
        }
    .end annotation

    .line 133
    invoke-virtual {p4}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinNum()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 134
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p4}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    invoke-virtual {p4}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getMark()Ljava/lang/String;

    move-result-object p1

    .line 136
    invoke-virtual {p4}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinClase()I

    move-result v1

    .line 137
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v2, 0x1

    xor-int/2addr p1, v2

    .line 138
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p5, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p5

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    const-string p1, ""

    move-object v4, p1

    const/4 p1, 0x0

    .line 141
    :goto_0
    invoke-virtual {p4}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge p1, v5, :cond_0

    .line 142
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 144
    :cond_0
    invoke-virtual {p2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    invoke-virtual {p2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const p1, -0xff0100

    if-ne v1, v2, :cond_4

    if-eqz p5, :cond_3

    .line 152
    invoke-virtual {p3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const/16 p2, -0x100

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    .line 154
    :cond_3
    invoke-virtual {p3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    :cond_4
    const/4 p2, 0x2

    if-ne v1, p2, :cond_6

    if-eqz p5, :cond_5

    .line 159
    invoke-virtual {p3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const/high16 p2, -0x10000

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v2, 0x0

    goto :goto_1

    .line 162
    :cond_5
    invoke-virtual {p3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_6
    :goto_1
    return v2
.end method


# virtual methods
.method public init(Ljava/util/Map;Lcom/yanhua/femv2/xml/mode/PinConfig;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Byte;",
            ">;",
            "Lcom/yanhua/femv2/xml/mode/PinConfig;",
            ")V"
        }
    .end annotation

    move-object/from16 v6, p0

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 62
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00bc

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    const v0, 0x7f0900aa

    .line 63
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/Button;

    const v0, 0x7f0900df

    .line 64
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/Button;

    const v0, 0x7f0904a4

    .line 66
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 67
    new-instance v10, Landroid/util/SparseArray;

    const/16 v1, 0x8

    invoke-direct {v10, v1}, Landroid/util/SparseArray;-><init>(I)V

    .line 68
    new-instance v11, Landroid/util/SparseArray;

    invoke-direct {v11, v1}, Landroid/util/SparseArray;-><init>(I)V

    .line 69
    new-instance v12, Landroid/util/SparseArray;

    invoke-direct {v12, v1}, Landroid/util/SparseArray;-><init>(I)V

    const v2, 0x7f0902b3

    .line 70
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v10, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902b4

    .line 71
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v4, 0x2

    invoke-virtual {v10, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902b5

    .line 72
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v5, 0x3

    invoke-virtual {v10, v5, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902b6

    .line 73
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v13, 0x4

    invoke-virtual {v10, v13, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902b7

    .line 74
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v14, 0x5

    invoke-virtual {v10, v14, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902b8

    .line 75
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v15, 0x6

    invoke-virtual {v10, v15, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902b9

    .line 76
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v15, 0x7

    invoke-virtual {v10, v15, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902ba

    .line 77
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v10, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c3

    .line 78
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v11, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c4

    .line 79
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v11, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c5

    .line 80
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v11, v5, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c6

    .line 81
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v11, v13, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c7

    .line 82
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v11, v14, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c8

    .line 83
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v14, 0x6

    invoke-virtual {v11, v14, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c9

    .line 84
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v11, v15, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902ca

    .line 85
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v11, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902bb

    .line 86
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v12, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902bc

    .line 87
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v12, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902bd

    .line 88
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v12, v5, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902be

    .line 89
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v12, v13, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902bf

    .line 90
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v4, 0x5

    invoke-virtual {v12, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c0

    .line 91
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v12, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c1

    .line 92
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v12, v15, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v2, 0x7f0902c2

    .line 93
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v12, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 95
    new-instance v13, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v13, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 96
    invoke-virtual/range {p2 .. p2}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getPins()Ljava/util/List;

    move-result-object v2

    .line 97
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->size()I

    move-result v3

    const/4 v14, 0x0

    if-ne v3, v1, :cond_1

    .line 98
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 100
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :cond_2
    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v2, v11

    move-object v3, v12

    move-object/from16 v5, p1

    .line 101
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->setPinStatus(Landroid/util/SparseArray;Landroid/util/SparseArray;Landroid/util/SparseArray;Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 103
    invoke-virtual {v13}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 104
    invoke-virtual {v13, v14}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    .line 106
    :cond_3
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$1;

    invoke-direct {v0, v6}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;)V

    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;

    invoke-direct {v0, v6, v13}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {v9, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    invoke-virtual {v6, v7}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->setContentView(Landroid/view/View;)V

    .line 122
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 123
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 124
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 125
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 126
    invoke-virtual {v6, v14}, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->setCancelable(Z)V

    :cond_4
    :goto_1
    return-void
.end method
