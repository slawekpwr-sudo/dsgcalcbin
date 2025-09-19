.class Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$4;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "RongDirectCtrl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->joinGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$4;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 162
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$4;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 0

    .line 158
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$4;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->success(Ljava/lang/Object;)V

    return-void
.end method
