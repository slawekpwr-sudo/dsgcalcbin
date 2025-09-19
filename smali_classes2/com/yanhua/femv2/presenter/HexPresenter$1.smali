.class Lcom/yanhua/femv2/presenter/HexPresenter$1;
.super Ljava/lang/Object;
.source "HexPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/HexPresenter;->endBussiness()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/presenter/HexPresenter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/HexPresenter;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$1;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$1;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$1;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->close()V

    .line 212
    sget-object v0, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    const-string v1, "\u5173\u95ed\u8bbe\u5907TCP\u6b63\u5e38"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
