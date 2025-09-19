.class Lcom/yanhua/femv2/activity/DeviceAuthInfo$4;
.super Ljava/lang/Object;
.source "DeviceAuthInfo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/DeviceAuthInfo;->loadAuthInfoListFromServer(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/lang/String;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$4;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$4;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 138
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$4;->val$id:Ljava/lang/String;

    .line 139
    invoke-static {v0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->getDescriptionList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$4;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$500(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 142
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
