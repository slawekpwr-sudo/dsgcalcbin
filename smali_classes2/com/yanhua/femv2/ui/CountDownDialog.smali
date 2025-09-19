.class public Lcom/yanhua/femv2/ui/CountDownDialog;
.super Landroid/app/Dialog;
.source "CountDownDialog.java"


# instance fields
.field call:Lcom/yanhua/femv2/ui/DialogUtil$Callback;

.field isControl:Z

.field mCancleBtn:Landroid/widget/Button;

.field mContext:Landroid/content/Context;

.field mCountTv:Landroid/widget/TextView;

.field mHandler:Landroid/os/Handler;

.field mTimer:Landroid/os/CountDownTimer;

.field mTipTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mContext:Landroid/content/Context;

    const p1, 0x7f0c0083

    .line 36
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/CountDownDialog;->setContentView(I)V

    .line 37
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mHandler:Landroid/os/Handler;

    .line 38
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/CountDownDialog;->initView()V

    const/4 p1, 0x0

    .line 39
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/CountDownDialog;->setCancelable(Z)V

    return-void
.end method

.method static synthetic access$001(Lcom/yanhua/femv2/ui/CountDownDialog;)V
    .locals 0

    .line 21
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method static synthetic access$101(Lcom/yanhua/femv2/ui/CountDownDialog;)V
    .locals 0

    .line 21
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private initView()V
    .locals 7

    const v0, 0x7f0904a6

    .line 48
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mTipTv:Landroid/widget/TextView;

    const v0, 0x7f0900e6

    .line 49
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mCountTv:Landroid/widget/TextView;

    const v0, 0x7f0900b0

    .line 50
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/CountDownDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mCancleBtn:Landroid/widget/Button;

    .line 51
    new-instance v0, Lcom/yanhua/femv2/ui/CountDownDialog$1;

    const-wide/16 v3, 0x7530

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/ui/CountDownDialog$1;-><init>(Lcom/yanhua/femv2/ui/CountDownDialog;JJ)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mTimer:Landroid/os/CountDownTimer;

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mCancleBtn:Landroid/widget/Button;

    new-instance v1, Lcom/yanhua/femv2/ui/CountDownDialog$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/CountDownDialog$2;-><init>(Lcom/yanhua/femv2/ui/CountDownDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/ui/CountDownDialog$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/CountDownDialog$5;-><init>(Lcom/yanhua/femv2/ui/CountDownDialog;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setCallback(Lcom/yanhua/femv2/ui/DialogUtil$Callback;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->call:Lcom/yanhua/femv2/ui/DialogUtil$Callback;

    return-void
.end method

.method public setTip(Ljava/lang/String;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/ui/CountDownDialog$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/ui/CountDownDialog$3;-><init>(Lcom/yanhua/femv2/ui/CountDownDialog;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public show()V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/ui/CountDownDialog;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/ui/CountDownDialog$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/ui/CountDownDialog$4;-><init>(Lcom/yanhua/femv2/ui/CountDownDialog;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
