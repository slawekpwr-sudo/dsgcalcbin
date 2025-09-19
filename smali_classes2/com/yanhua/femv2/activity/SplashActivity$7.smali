.class Lcom/yanhua/femv2/activity/SplashActivity$7;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->startUnzip(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 527
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 530
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$500(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 531
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1000(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 532
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$600(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 533
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$700(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v2, "0%"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$800(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v8, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    .line 535
    invoke-static {v8}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1100(Lcom/yanhua/femv2/activity/SplashActivity;)I

    move-result v8

    add-int/2addr v8, v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v1

    iget-object v8, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v8}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1200(Lcom/yanhua/femv2/activity/SplashActivity;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v3

    const-string v8, "%d/%d"

    invoke-static {v5, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    const v5, 0x7f10057e

    .line 534
    invoke-virtual {v2, v5, v4}, Lcom/yanhua/femv2/activity/SplashActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 536
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1000(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    const-string v4, "MB"

    const-wide/16 v5, 0x0

    .line 537
    invoke-static {v5, v6, v4}, Lcom/yanhua/femv2/utils/Util;->getSizeFormat(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$7;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    .line 538
    invoke-static {v1}, Lcom/yanhua/femv2/activity/SplashActivity;->access$900(Lcom/yanhua/femv2/activity/SplashActivity;)J

    move-result-wide v5

    invoke-static {v5, v6, v4}, Lcom/yanhua/femv2/utils/Util;->getSizeFormat(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v3

    const-string v1, "%s/%s"

    .line 536
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
