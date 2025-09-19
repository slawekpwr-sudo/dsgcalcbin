.class Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1$1;
.super Ljava/lang/Object;
.source "UserLoginManager.java"

# interfaces
.implements Lcom/umeng/message/tag/TagManager$TCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1;->onMessage(ZLcom/umeng/message/common/inter/ITagManager$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1$1;->this$2:Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessage(ZLcom/umeng/message/common/inter/ITagManager$Result;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onMessage(ZLjava/lang/Object;)V
    .locals 0

    .line 73
    check-cast p2, Lcom/umeng/message/common/inter/ITagManager$Result;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1$1;->onMessage(ZLcom/umeng/message/common/inter/ITagManager$Result;)V

    return-void
.end method
