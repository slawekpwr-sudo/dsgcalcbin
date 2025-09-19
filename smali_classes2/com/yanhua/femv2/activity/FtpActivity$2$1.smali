.class Lcom/yanhua/femv2/activity/FtpActivity$2$1;
.super Ljava/lang/Object;
.source "FtpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FtpActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/FtpActivity$2;

.field final synthetic val$isNetOK:Z

.field final synthetic val$wifiName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FtpActivity$2;ZLjava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/FtpActivity$2;

    iput-boolean p2, p0, Lcom/yanhua/femv2/activity/FtpActivity$2$1;->val$isNetOK:Z

    iput-object p3, p0, Lcom/yanhua/femv2/activity/FtpActivity$2$1;->val$wifiName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FtpActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/FtpActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FtpActivity$2;->this$0:Lcom/yanhua/femv2/activity/FtpActivity;

    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/FtpActivity$2$1;->val$isNetOK:Z

    iget-object v2, p0, Lcom/yanhua/femv2/activity/FtpActivity$2$1;->val$wifiName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/FtpActivity;->access$100(Lcom/yanhua/femv2/activity/FtpActivity;ZLjava/lang/String;)V

    return-void
.end method
