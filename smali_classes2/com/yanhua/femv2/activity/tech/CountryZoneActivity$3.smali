.class Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;
.super Ljava/lang/Object;
.source "CountryZoneActivity.java"

# interfaces
.implements Landroid/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 5

    .line 78
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$100(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 81
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$400(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    move-result-object v2

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v3

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v4}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$300(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v2, p1, v3, v4}, Lcom/yanhua/femv2/presenter/CountryZonePresenter;->filterData(Ljava/lang/String;ILjava/util/Map;)Ljava/util/Map;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$202(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;Ljava/util/Map;)Ljava/util/Map;

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->adapter:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$200(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->resetData(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 84
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 86
    :goto_0
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 1

    .line 72
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1
.end method
