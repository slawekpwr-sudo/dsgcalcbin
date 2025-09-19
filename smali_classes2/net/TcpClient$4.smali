.class Lnet/TcpClient$4;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/TcpClient;->startHeartbeat(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/TcpClient;


# direct methods
.method constructor <init>(Lnet/TcpClient;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lnet/TcpClient$4;->this$0:Lnet/TcpClient;

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 187
    :try_start_0
    iget-object v0, p0, Lnet/TcpClient$4;->this$0:Lnet/TcpClient;

    invoke-virtual {v0}, Lnet/TcpClient;->heartbeat()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 189
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
