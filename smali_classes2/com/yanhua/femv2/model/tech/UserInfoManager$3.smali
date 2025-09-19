.class Lcom/yanhua/femv2/model/tech/UserInfoManager$3;
.super Ljava/lang/Object;
.source "UserInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriendsSyn(IZ)Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$friendList:Ljava/util/Map;

.field final synthetic val$userId:I


# direct methods
.method constructor <init>(ILjava/util/Map;)V
    .locals 0

    .line 183
    iput p1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$3;->val$userId:I

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$3;->val$friendList:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 186
    iget v0, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$3;->val$userId:I

    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$3;->val$friendList:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->access$200(ILjava/util/Map;)V

    return-void
.end method
