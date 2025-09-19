.class public Lcom/yanhua/femv2/model/tech/CountryZoneInfo;
.super Ljava/lang/Object;
.source "CountryZoneInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/model/tech/CountryZoneInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private countryCn:Ljava/lang/String;

.field private countryCode:Ljava/lang/String;

.field private countryEn:Ljava/lang/String;

.field private countryNo:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 70
    new-instance v0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCode:Ljava/lang/String;

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryEn:Ljava/lang/String;

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCn:Ljava/lang/String;

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryNo:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCode:Ljava/lang/String;

    .line 21
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryEn:Ljava/lang/String;

    .line 22
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCn:Ljava/lang/String;

    .line 23
    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryNo:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCountryCn()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCn:Ljava/lang/String;

    return-object v0
.end method

.method public getCountryCode()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCode:Ljava/lang/String;

    return-object v0
.end method

.method public getCountryEn()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryEn:Ljava/lang/String;

    return-object v0
.end method

.method public getCountryNo()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryNo:Ljava/lang/String;

    return-object v0
.end method

.method public setCountryCn(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCn:Ljava/lang/String;

    return-void
.end method

.method public setCountryCode(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCode:Ljava/lang/String;

    return-void
.end method

.method public setCountryEn(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryEn:Ljava/lang/String;

    return-void
.end method

.method public setCountryNo(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryNo:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 92
    :try_start_0
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const-string v1, "countryCode:%s\ncountryEn:%s\ncountryCn:%s\ncountryNo:%d"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCode:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryEn:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCn:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryNo:Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 96
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 98
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 83
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryEn:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 85
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryCn:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 86
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->countryNo:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
