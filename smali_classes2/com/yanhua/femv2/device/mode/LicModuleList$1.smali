.class Lcom/yanhua/femv2/device/mode/LicModuleList$1;
.super Ljava/lang/Object;
.source "LicModuleList.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/mode/LicModuleList;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/mode/LicModuleList;

.field final synthetic val$filePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/mode/LicModuleList;Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$1;->this$0:Lcom/yanhua/femv2/device/mode/LicModuleList;

    iput-object p2, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$1;->val$filePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$1;->this$0:Lcom/yanhua/femv2/device/mode/LicModuleList;

    iget-object v1, p0, Lcom/yanhua/femv2/device/mode/LicModuleList$1;->val$filePath:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/mode/LicModuleList;->access$000(Lcom/yanhua/femv2/device/mode/LicModuleList;Ljava/lang/String;)V

    return-void
.end method
