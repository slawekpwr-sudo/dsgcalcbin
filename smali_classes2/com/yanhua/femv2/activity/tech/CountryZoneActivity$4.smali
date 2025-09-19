.class Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;
.super Ljava/lang/Object;
.source "CountryZoneActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->initZoneData()V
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

    .line 95
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    .line 110
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$500(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    .line 111
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$600(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$500(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    if-nez p1, :cond_0

    .line 100
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$600(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)V

    return-void

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$400(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/presenter/CountryZonePresenter;->initData(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$302(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$202(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;Ljava/util/Map;)Ljava/util/Map;

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$400(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/presenter/CountryZonePresenter;->saveFile(Ljava/lang/String;)V

    .line 105
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->adapter:Lcom/yanhua/femv2/adapter/CountryZoneAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;->access$200(Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/CountryZoneAdapter;->resetData(Ljava/util/Map;)V

    return-void
.end method
