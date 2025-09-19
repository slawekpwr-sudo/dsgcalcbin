.class Lcom/yanhua/femv2/presenter/CountryZonePresenter$1;
.super Ljava/lang/Object;
.source "CountryZonePresenter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/CountryZonePresenter;->initData(Ljava/lang/String;)Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/presenter/CountryZonePresenter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/CountryZonePresenter;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/CountryZonePresenter$1;->this$0:Lcom/yanhua/femv2/presenter/CountryZonePresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/yanhua/femv2/model/tech/CountryZoneInfo;Lcom/yanhua/femv2/model/tech/CountryZoneInfo;)I
    .locals 2

    .line 97
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    .line 98
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryCn()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryEn()Ljava/lang/String;

    move-result-object p1

    .line 99
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v0

    if-ne v1, v0, :cond_1

    .line 100
    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryCn()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryEn()Ljava/lang/String;

    move-result-object p2

    .line 101
    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 94
    check-cast p1, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    check-cast p2, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/presenter/CountryZonePresenter$1;->compare(Lcom/yanhua/femv2/model/tech/CountryZoneInfo;Lcom/yanhua/femv2/model/tech/CountryZoneInfo;)I

    move-result p1

    return p1
.end method
