.class Lcom/yanhua/femv2/net/ShareSDKUtils$3;
.super Ljava/lang/Object;
.source "ShareSDKUtils.java"

# interfaces
.implements Lcn/sharesdk/framework/ShareSDKCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/net/ShareSDKUtils;->getAuthInfo(Ljava/util/HashMap;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcn/sharesdk/framework/ShareSDKCallback<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/net/ShareSDKUtils;

.field final synthetic val$isValid:[Z


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/net/ShareSDKUtils;[Z)V
    .locals 0

    .line 410
    iput-object p1, p0, Lcom/yanhua/femv2/net/ShareSDKUtils$3;->this$0:Lcom/yanhua/femv2/net/ShareSDKUtils;

    iput-object p2, p0, Lcom/yanhua/femv2/net/ShareSDKUtils$3;->val$isValid:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallback(Ljava/lang/Boolean;)V
    .locals 2

    .line 413
    iget-object v0, p0, Lcom/yanhua/femv2/net/ShareSDKUtils$3;->val$isValid:[Z

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v1, 0x0

    aput-boolean p1, v0, v1

    return-void
.end method

.method public bridge synthetic onCallback(Ljava/lang/Object;)V
    .locals 0

    .line 410
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/net/ShareSDKUtils$3;->onCallback(Ljava/lang/Boolean;)V

    return-void
.end method
