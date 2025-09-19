.class Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;
.super Ljava/lang/Object;
.source "ShowFunctionActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

.field final synthetic val$functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;Lcom/yanhua/femv2/adapter/FunctionAdapter;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->val$functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->val$functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 108
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p3

    const p4, -0x58bfa1a1

    const/4 p5, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p3, p4, :cond_2

    const p4, 0x2eefaa

    if-eq p3, p4, :cond_1

    const p4, 0x36452d

    if-eq p3, p4, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, "text"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const-string p3, "data"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x2

    goto :goto_1

    :cond_2
    const-string p3, "image-text"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p2, -0x1

    :goto_1
    const-string p3, "isUserFile"

    const-string p4, "RelationPath"

    const-string v2, "function_bussniss_key"

    const-string v3, "function_id_key"

    if-eqz p2, :cond_a

    if-eq p2, v1, :cond_9

    if-eq p2, v0, :cond_4

    goto/16 :goto_3

    .line 128
    :cond_4
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$200(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Z

    move-result p2

    const/4 p3, 0x3

    if-eqz p2, :cond_6

    .line 130
    invoke-static {}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$500()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object p2

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/yanhua/femv2/support/MenuManager;->getRelationUrl(J)Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 133
    invoke-static {p2, p1}, Lcom/yanhua/femv2/net/ServerConf;->getResFullUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 134
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->isOnlineVersion()Z

    move-result v2

    if-nez v2, :cond_5

    new-array p3, p3, [Ljava/lang/String;

    const-string p4, "CCDP_Web"

    .line 135
    invoke-static {p4}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    aput-object p4, p3, p5

    aput-object p2, p3, v1

    aput-object p1, p3, v0

    invoke-static {p3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 136
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$500()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    const-class p3, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "load_url_key"

    .line 139
    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_3

    :cond_6
    new-array p2, p3, [Ljava/lang/String;

    .line 143
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object p4

    aput-object p4, p2, p5

    .line 144
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object p4

    aput-object p4, p2, v1

    const-string p4, "0003"

    aput-object p4, p2, v0

    .line 142
    invoke-static {v1, v1, p2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 145
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 146
    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v2, v1, :cond_8

    .line 147
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath2()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_7

    new-array p2, p3, [Ljava/lang/String;

    .line 149
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object p3

    aput-object p3, p2, p5

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath2()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v1

    aput-object p4, p2, v0

    .line 148
    invoke-static {v1, v1, p2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    .line 152
    :cond_7
    invoke-static {}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$500()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 156
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$600(Lcom/yanhua/femv2/activity/ShowFunctionActivity;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 119
    :cond_9
    new-instance p2, Landroid/content/Intent;

    iget-object p5, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p5, p5, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p5, p5, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    const-class v0, Lcom/yanhua/femv2/activity/ShowFunctionTextActivity;

    invoke-direct {p2, p5, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 121
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v0

    invoke-virtual {p2, v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 122
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$200(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Z

    move-result p1

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$300(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$400(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    .line 110
    :cond_a
    new-instance p2, Landroid/content/Intent;

    iget-object p5, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p5, p5, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p5, p5, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    const-class v0, Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-direct {p2, p5, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 112
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getId()J

    move-result-wide v0

    invoke-virtual {p2, v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 113
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$200(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Z

    move-result p1

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$300(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->access$400(Lcom/yanhua/femv2/activity/ShowFunctionActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3$1;->this$2:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1$3;->this$1:Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ShowFunctionActivity$1;->this$0:Lcom/yanhua/femv2/activity/ShowFunctionActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/ShowFunctionActivity;->startActivity(Landroid/content/Intent;)V

    :goto_3
    return-void
.end method
