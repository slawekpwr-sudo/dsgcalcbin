.class Lcom/yanhua/femv2/net/ShareSDKUtils$1;
.super Ljava/lang/Object;
.source "ShareSDKUtils.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/net/ShareSDKUtils;->initSDKAndSetPlatfromConfig(Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/net/ShareSDKUtils;

.field final synthetic val$devInfo:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/net/ShareSDKUtils;Ljava/util/HashMap;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils$1;->this$0:Lcom/yanhua/femv2/net/ShareSDKUtils;

    iput-object p2, p0, Lcom/yanhua/femv2/net/ShareSDKUtils$1;->val$devInfo:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 274
    iget-object p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils$1;->val$devInfo:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 275
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcn/sharesdk/framework/ShareSDK;->platformIdToName(I)Ljava/lang/String;

    move-result-object v1

    .line 276
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {v1, v0}, Lcn/sharesdk/framework/ShareSDK;->setPlatformDevInfo(Ljava/lang/String;Ljava/util/HashMap;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
