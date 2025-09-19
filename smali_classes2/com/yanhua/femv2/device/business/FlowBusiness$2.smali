.class Lcom/yanhua/femv2/device/business/FlowBusiness$2;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->processDownload_2108([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 550
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 1

    .line 558
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$2;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(Ljava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    return-void
.end method

.method public success(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
