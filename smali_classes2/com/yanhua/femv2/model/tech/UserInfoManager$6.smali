.class Lcom/yanhua/femv2/model/tech/UserInfoManager$6;
.super Ljava/lang/Object;
.source "UserInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerListLocalProcess(ILorg/json/JSONArray;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$remainRoleIds:[I

.field final synthetic val$userRole:I


# direct methods
.method constructor <init>(I[I)V
    .locals 0

    .line 445
    iput p1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$6;->val$userRole:I

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$6;->val$remainRoleIds:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 448
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget v1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$6;->val$userRole:I

    iget-object v2, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$6;->val$remainRoleIds:[I

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->synRoles(I[I)I

    return-void
.end method
