.class Lcom/yanhua/femv2/support/FtpService$2$1;
.super Ljava/lang/Object;
.source "FtpService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/FtpService$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/support/FtpService$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/FtpService$2;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/yanhua/femv2/support/FtpService$2$1;->this$1:Lcom/yanhua/femv2/support/FtpService$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2$1;->this$1:Lcom/yanhua/femv2/support/FtpService$2;

    iget-object v0, v0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/FtpService;->release()V

    return-void
.end method
