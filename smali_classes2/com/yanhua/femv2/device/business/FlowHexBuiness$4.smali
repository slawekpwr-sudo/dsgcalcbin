.class Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;
.super Ljava/lang/Object;
.source "FlowHexBuiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowHexBuiness;->downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

.field final synthetic val$bFileName:[B

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V
    .locals 0

    .line 996
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$fileName:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$bFileName:[B

    iput-object p5, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 999
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$path:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$fileName:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getDownloadBinPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1000
    new-instance v1, Lcom/yanhua/femv2/net/http/FileResponse;

    new-instance v2, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;-><init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;)V

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$file:Ljava/io/File;

    invoke-direct {v1, v2, v3}, Lcom/yanhua/femv2/net/http/FileResponse;-><init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Ljava/io/File;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/net/http/HTTPClient;->get(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method
