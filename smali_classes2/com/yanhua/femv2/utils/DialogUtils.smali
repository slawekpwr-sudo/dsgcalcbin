.class public Lcom/yanhua/femv2/utils/DialogUtils;
.super Ljava/lang/Object;
.source "DialogUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;,
        Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;,
        Lcom/yanhua/femv2/utils/DialogUtils$CallBack;
    }
.end annotation


# static fields
.field public static instance:Lcom/yanhua/femv2/utils/DialogUtils;


# instance fields
.field public dialog:Landroid/app/Dialog;

.field public dialogTip:Landroid/app/Dialog;

.field private mHandler:Landroid/os/Handler;

.field private mImageViewLoad:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/utils/DialogUtils;)Landroid/widget/ImageView;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mImageViewLoad:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/utils/DialogUtils;Landroid/widget/ImageView;)Landroid/widget/ImageView;
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mImageViewLoad:Landroid/widget/ImageView;

    return-object p1
.end method

.method public static getInstance()Lcom/yanhua/femv2/utils/DialogUtils;
    .locals 2

    .line 39
    sget-object v0, Lcom/yanhua/femv2/utils/DialogUtils;->instance:Lcom/yanhua/femv2/utils/DialogUtils;

    if-nez v0, :cond_1

    .line 40
    const-class v0, Lcom/yanhua/femv2/utils/DialogUtils;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/utils/DialogUtils;->instance:Lcom/yanhua/femv2/utils/DialogUtils;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Lcom/yanhua/femv2/utils/DialogUtils;

    invoke-direct {v1}, Lcom/yanhua/femv2/utils/DialogUtils;-><init>()V

    sput-object v1, Lcom/yanhua/femv2/utils/DialogUtils;->instance:Lcom/yanhua/femv2/utils/DialogUtils;

    .line 44
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 46
    :cond_1
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/utils/DialogUtils;->instance:Lcom/yanhua/femv2/utils/DialogUtils;

    return-object v0
.end method


# virtual methods
.method public hideTip()V
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils;->dialogTip:Landroid/app/Dialog;

    if-nez v0, :cond_0

    return-void

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/utils/DialogUtils$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/utils/DialogUtils$5;-><init>(Lcom/yanhua/femv2/utils/DialogUtils;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showChangeTip(Landroid/content/Context;Ljava/lang/String;Landroid/text/Spanned;Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;)V
    .locals 2

    .line 124
    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-direct {p1, p3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 125
    new-instance p3, Landroid/text/style/UnderlineSpan;

    invoke-direct {p3}, Landroid/text/style/UnderlineSpan;-><init>()V

    const/4 v0, 0x0

    const/16 v1, 0x33

    invoke-virtual {p1, p3, v0, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 126
    iget-object p3, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/utils/DialogUtils$3;

    invoke-direct {v0, p0, p2, p1, p4}, Lcom/yanhua/femv2/utils/DialogUtils$3;-><init>(Lcom/yanhua/femv2/utils/DialogUtils;Ljava/lang/String;Landroid/text/SpannableStringBuilder;Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showLoadTip(Ljava/lang/String;)V
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/utils/DialogUtils$4;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/utils/DialogUtils$4;-><init>(Lcom/yanhua/femv2/utils/DialogUtils;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showTip(Landroid/content/Context;Ljava/lang/String;Landroid/text/Spanned;ZLcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;)V
    .locals 7

    .line 86
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mHandler:Landroid/os/Handler;

    new-instance v6, Lcom/yanhua/femv2/utils/DialogUtils$2;

    move-object v0, v6

    move-object v1, p0

    move v2, p4

    move-object v3, p2

    move-object v4, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/utils/DialogUtils$2;-><init>(Lcom/yanhua/femv2/utils/DialogUtils;ZLjava/lang/String;Landroid/text/Spanned;Lcom/yanhua/femv2/utils/DialogUtils$ClosedButtonCallBack;)V

    invoke-virtual {p1, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V
    .locals 3

    .line 218
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c017a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 219
    new-instance v1, Landroid/app/Dialog;

    const v2, 0x7f1100ca

    invoke-direct {v1, p1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/yanhua/femv2/utils/DialogUtils;->dialog:Landroid/app/Dialog;

    const v1, 0x7f0904a5

    .line 220
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0900df

    .line 221
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 222
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f0900aa

    .line 223
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    const p2, 0x7f100539

    .line 224
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 225
    new-instance p1, Lcom/yanhua/femv2/utils/DialogUtils$6;

    invoke-direct {p1, p0, p3}, Lcom/yanhua/femv2/utils/DialogUtils$6;-><init>(Lcom/yanhua/femv2/utils/DialogUtils;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 236
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils;->dialog:Landroid/app/Dialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 237
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;Z)V
    .locals 0

    .line 241
    new-instance p4, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p4, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 242
    invoke-virtual {p4, p2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 243
    new-instance p1, Lcom/yanhua/femv2/utils/DialogUtils$7;

    invoke-direct {p1, p0, p4, p3}, Lcom/yanhua/femv2/utils/DialogUtils$7;-><init>(Lcom/yanhua/femv2/utils/DialogUtils;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V

    invoke-virtual {p4, p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 255
    invoke-virtual {p4}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    return-void
.end method

.method public showTip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DialogUtils;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/utils/DialogUtils$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/yanhua/femv2/utils/DialogUtils$1;-><init>(Lcom/yanhua/femv2/utils/DialogUtils;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
