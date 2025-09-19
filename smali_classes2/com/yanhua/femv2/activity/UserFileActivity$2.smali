.class Lcom/yanhua/femv2/activity/UserFileActivity$2;
.super Ljava/lang/Object;
.source "UserFileActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UserFileActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

.field final synthetic val$functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UserFileActivity;Lcom/yanhua/femv2/adapter/FunctionAdapter;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2;->val$functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 179
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2;->val$functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/adapter/FunctionAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/other/FunctionItem;

    .line 180
    invoke-static {}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$100()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u529f\u80fd:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getName()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    invoke-static {}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$100()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getKey()Ljava/lang/String;

    move-result-object p2

    const-string p3, "app"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    const-string p2, "ic"

    invoke-static {p2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$000(Lcom/yanhua/femv2/activity/UserFileActivity;Ljava/lang/String;)V

    return-void

    .line 185
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getKey()Ljava/lang/String;

    move-result-object p2

    const-string p3, "isn"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    const-string p2, "js_files"

    invoke-static {p2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$000(Lcom/yanhua/femv2/activity/UserFileActivity;Ljava/lang/String;)V

    return-void

    .line 190
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;

    invoke-direct {p3, p0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/UserFileActivity$2;Lcom/yanhua/femv2/model/other/FunctionItem;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
