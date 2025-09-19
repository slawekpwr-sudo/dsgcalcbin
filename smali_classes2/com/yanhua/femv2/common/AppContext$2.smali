.class Lcom/yanhua/femv2/common/AppContext$2;
.super Ljava/lang/Object;
.source "AppContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/common/AppContext;->initUmengSDK()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/common/AppContext;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/common/AppContext;)V
    .locals 0

    .line 692
    iput-object p1, p0, Lcom/yanhua/femv2/common/AppContext$2;->this$0:Lcom/yanhua/femv2/common/AppContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 695
    iget-object v0, p0, Lcom/yanhua/femv2/common/AppContext$2;->this$0:Lcom/yanhua/femv2/common/AppContext;

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/helper/PushHelper;->init(Landroid/content/Context;)V

    return-void
.end method
