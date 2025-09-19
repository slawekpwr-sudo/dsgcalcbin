.class Lcom/yanhua/femv2/activity/SplashActivity$11;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->onCopyPercentage(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;

.field final synthetic val$percentage:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;I)V
    .locals 0

    .line 628
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$11;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/SplashActivity$11;->val$percentage:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 631
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$11;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$600(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$11;->val$percentage:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 632
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$11;->val$percentage:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "%d%%"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 633
    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$11;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/SplashActivity;->access$700(Lcom/yanhua/femv2/activity/SplashActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
