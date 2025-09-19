.class Lcom/yanhua/femv2/activity/SplashActivity$6;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->startDownload(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 510
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 513
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$500(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 514
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$600(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 515
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$700(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v2, "0%"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 516
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$800(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const v3, 0x7f100147

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 517
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1000(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "MB"

    const-wide/16 v4, 0x0

    .line 518
    invoke-static {v4, v5, v3}, Lcom/yanhua/femv2/utils/Util;->getSizeFormat(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$6;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    .line 519
    invoke-static {v1}, Lcom/yanhua/femv2/activity/SplashActivity;->access$900(Lcom/yanhua/femv2/activity/SplashActivity;)J

    move-result-wide v4

    invoke-static {v4, v5, v3}, Lcom/yanhua/femv2/utils/Util;->getSizeFormat(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "%s/%s"

    .line 517
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
