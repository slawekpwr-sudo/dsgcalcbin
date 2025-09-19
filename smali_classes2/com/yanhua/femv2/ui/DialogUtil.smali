.class public Lcom/yanhua/femv2/ui/DialogUtil;
.super Ljava/lang/Object;
.source "DialogUtil.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/DialogUtil$Callback;
    }
.end annotation


# instance fields
.field private CANCEL:Ljava/lang/String;

.field private btn1:Landroid/widget/Button;

.field private btn2:Landroid/widget/Button;

.field private btn3:Landroid/widget/Button;

.field private btn4:Landroid/widget/Button;

.field private btn5:Landroid/widget/Button;

.field private btn6:Landroid/widget/Button;

.field private buttons:[Landroid/widget/Button;

.field private hexProcessImg:Landroid/widget/ImageView;

.field private hexProcessTv:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field private mCountDownDialog:Lcom/yanhua/femv2/ui/CountDownDialog;

.field private mFlow:Lcom/yanhua/femv2/device/business/Flow;

.field private mHandler:Landroid/os/Handler;

.field private mLayout:I

.field private mTipDialog:Landroid/app/Dialog;

.field private mTipTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    .line 56
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    const v1, 0x7f1000a4

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->CANCEL:Ljava/lang/String;

    .line 57
    new-instance v0, Lcom/yanhua/femv2/ui/CountDownDialog;

    const v1, 0x7f1100cc

    invoke-direct {v0, p1, v1}, Lcom/yanhua/femv2/ui/CountDownDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mCountDownDialog:Lcom/yanhua/femv2/ui/CountDownDialog;

    .line 58
    new-instance p1, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    const v1, 0x7f1100ca

    invoke-direct {p1, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    .line 59
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/DialogUtil;->initTipDialog()V

    .line 60
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mCountDownDialog:Lcom/yanhua/femv2/ui/CountDownDialog;

    new-instance v0, Lcom/yanhua/femv2/ui/DialogUtil$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/DialogUtil$1;-><init>(Lcom/yanhua/femv2/ui/DialogUtil;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->setCallback(Lcom/yanhua/femv2/ui/DialogUtil$Callback;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    const v0, 0x7f1000a4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->CANCEL:Ljava/lang/String;

    .line 72
    new-instance p1, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    const v1, 0x7f1100ca

    invoke-direct {p1, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    .line 73
    iput p2, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mLayout:I

    .line 74
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/DialogUtil;)Landroid/app/Dialog;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/DialogUtil;)Landroid/content/Context;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private initTipDialog()V
    .locals 4

    .line 128
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c017a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a6

    .line 129
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipTv:Landroid/widget/TextView;

    const v1, 0x7f0900df

    .line 130
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 131
    iget-object v2, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    const v3, 0x7f1000eb

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f0900aa

    .line 132
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 133
    iget-object v3, p0, Lcom/yanhua/femv2/ui/DialogUtil;->CANCEL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 134
    new-instance v3, Lcom/yanhua/femv2/ui/DialogUtil$2;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/ui/DialogUtil$2;-><init>(Lcom/yanhua/femv2/ui/DialogUtil;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    new-instance v1, Lcom/yanhua/femv2/ui/DialogUtil$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/DialogUtil$3;-><init>(Lcom/yanhua/femv2/ui/DialogUtil;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private setCountDownDialog(Lcom/yanhua/femv2/ui/CountDownDialog;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mCountDownDialog:Lcom/yanhua/femv2/ui/CountDownDialog;

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 0

    .line 194
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/DialogUtil;->dismissCountDownDialog()V

    .line 195
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/DialogUtil;->dismissTipDialog()V

    return-void
.end method

.method public dismissCountDownDialog()V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mCountDownDialog:Lcom/yanhua/femv2/ui/CountDownDialog;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public dismissTipDialog()V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 200
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_3

    .line 222
    :pswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mFlow:Lcom/yanhua/femv2/device/business/Flow;

    instance-of v0, p1, Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    .line 223
    check-cast p1, Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->clickTipBtn(I)V

    goto :goto_0

    .line 224
    :cond_0
    instance-of v0, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    if-eqz v0, :cond_1

    .line 225
    check-cast p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->clickTipBtn(I)V

    .line 227
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_6

    .line 228
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_3

    .line 212
    :pswitch_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mFlow:Lcom/yanhua/femv2/device/business/Flow;

    instance-of v0, p1, Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/4 v1, 0x2

    if-eqz v0, :cond_2

    .line 213
    check-cast p1, Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->clickTipBtn(I)V

    goto :goto_1

    .line 214
    :cond_2
    instance-of v0, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    if-eqz v0, :cond_3

    .line 215
    check-cast p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->clickTipBtn(I)V

    .line 217
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_6

    .line 218
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_3

    .line 202
    :pswitch_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mFlow:Lcom/yanhua/femv2/device/business/Flow;

    instance-of v0, p1, Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 203
    check-cast p1, Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->clickTipBtn(I)V

    goto :goto_2

    .line 204
    :cond_4
    instance-of v0, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    if-eqz v0, :cond_5

    .line 205
    check-cast p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->clickTipBtn(I)V

    .line 207
    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_6

    .line 208
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_6
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090092
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setTipDialog(Landroid/app/Dialog;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    return-void
.end method

.method public showCountDownDialog()V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mCountDownDialog:Lcom/yanhua/femv2/ui/CountDownDialog;

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->show()V

    :cond_0
    return-void
.end method

.method public showHexProcessDialog(Ljava/lang/String;)V
    .locals 3

    .line 117
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/DialogUtil;->dismissTipDialog()V

    .line 118
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901b0

    .line 119
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->hexProcessImg:Landroid/widget/ImageView;

    const v1, 0x7f0901b1

    .line 120
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->hexProcessTv:Landroid/widget/TextView;

    .line 121
    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->hexProcessTv:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 124
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->hexProcessImg:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    return-void
.end method

.method public showHexTipDialog(Ljava/util/Map;Ljava/lang/String;[Ljava/lang/String;Lcom/yanhua/femv2/device/business/Flow;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/TipMode;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/business/Flow;",
            ")V"
        }
    .end annotation

    .line 86
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/DialogUtil;->dismissTipDialog()V

    .line 87
    iput-object p4, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mFlow:Lcom/yanhua/femv2/device/business/Flow;

    .line 88
    iget-object p4, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mContext:Landroid/content/Context;

    invoke-static {p4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p4

    const v0, 0x7f0c0091

    const/4 v1, 0x0

    invoke-virtual {p4, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    const v0, 0x7f0904a6

    .line 89
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipTv:Landroid/widget/TextView;

    const v0, 0x7f090092

    .line 90
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn1:Landroid/widget/Button;

    const v0, 0x7f090093

    .line 91
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn2:Landroid/widget/Button;

    const v0, 0x7f090094

    .line 92
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn3:Landroid/widget/Button;

    const v0, 0x7f090095

    .line 93
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn4:Landroid/widget/Button;

    const v0, 0x7f090096

    .line 94
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn5:Landroid/widget/Button;

    const v0, 0x7f090097

    .line 95
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn6:Landroid/widget/Button;

    const/4 v0, 0x6

    new-array v0, v0, [Landroid/widget/Button;

    .line 96
    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn1:Landroid/widget/Button;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn2:Landroid/widget/Button;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn3:Landroid/widget/Button;

    const/4 v3, 0x2

    aput-object v1, v0, v3

    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn4:Landroid/widget/Button;

    const/4 v3, 0x3

    aput-object v1, v0, v3

    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn5:Landroid/widget/Button;

    const/4 v3, 0x4

    aput-object v1, v0, v3

    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->btn6:Landroid/widget/Button;

    const/4 v3, 0x5

    aput-object v1, v0, v3

    iput-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->buttons:[Landroid/widget/Button;

    if-eqz p1, :cond_0

    .line 98
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/device/mode/TipMode;

    if-eqz p2, :cond_0

    .line 100
    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object p2

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipTv:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 p2, 0x0

    .line 104
    :goto_0
    array-length v0, p3

    if-ge p2, v0, :cond_1

    .line 105
    aget-object v0, p3, p2

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/TipMode;

    .line 106
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v0

    .line 107
    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->buttons:[Landroid/widget/Button;

    aget-object v1, v1, p2

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    iget-object v1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->buttons:[Landroid/widget/Button;

    aget-object v1, v1, p2

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 109
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->buttons:[Landroid/widget/Button;

    aget-object v0, v0, p2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 111
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1, p4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 112
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 113
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public showTipDialog(Ljava/lang/String;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipTv:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 169
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object p1, p0, Lcom/yanhua/femv2/ui/DialogUtil;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
