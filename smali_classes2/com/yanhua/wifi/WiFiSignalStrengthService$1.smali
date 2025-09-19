.class Lcom/yanhua/wifi/WiFiSignalStrengthService$1;
.super Ljava/util/TimerTask;
.source "WiFiSignalStrengthService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/wifi/WiFiSignalStrengthService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;


# direct methods
.method constructor <init>(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$000(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$100(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)V

    return-void
.end method
