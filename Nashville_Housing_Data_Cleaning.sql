--Cleaning data
Select*from PortfolioProject.dbo.Nashvillehousing
--Standardize date format
Select saleDate,CONVERT(Date,SaleDate) From PortfolioProject.dbo.Nashvillehousing
--Populate Property Address data
Select *  from PortfolioProject.dbo.Nashvillehousing
order by ParcelID

Select a.ParcelID,a.PropertyAddress,b.ParcelID,b.PropertyAddress,ISNULL(a.PropertyAddress,b.PropertyAddress)FROM
PortfolioProject.dbo.Nashvillehousing a
JOIN PortfolioProject.dbo.Nashvillehousing b
 on a.ParcelID = b.ParcelID
 AND a.[UniqueID] <> b.[UniqueID]
 where a.PropertyAddress is null

 Update a
SET propertyAddress=ISNULL(a.PropertyAddress,b.PropertyAddress)
 From PortfolioProject.dbo.Nashvillehousing a
JOIN PortfolioProject.dbo.Nashvillehousing b
 on a.ParcelID = b.ParcelID
 AND a.[UniqueID] <> b.[UniqueID]


 --Breaking out Address into Individual Columns(Address,city,state)
 Select PropertyAddress from PortfolioProject.dbo.Nashvillehousing
order by ParcelID

select 
SUBSTRING(PropertyAddress, 1,CHARINDEX(',',PropertyAddress)-1) as Address,
SUBSTRING(PropertyAddress, CHARINDEX(',',PropertyAddress)+1,LEN(PropertyAddress)) as Address
from PortfolioProject.dbo.Nashvillehousing

ALTER TABLE NashvilleHousing
Add PropertySplitAddress Nvarchar(255);

Update Nashvillehousing
SET PropertySplitAddress = SUBSTRING(PropertyAddress, 1,CHARINDEX(',',PropertyAddress)-1)

ALTER TABLE NashvilleHousing
Add PropertySplitCity Nvarchar(255);

Update Nashvillehousing
SET PropertySplitCity =SUBSTRING(PropertyAddress, CHARINDEX(',',PropertyAddress)+1,LEN(PropertyAddress))


Select OwnerAddress
from PortfolioProject.dbo.Nashvillehousing

Select 
PARSENAME(REPLACE(OwnerAddress,',','.'),3),
PARSENAME(REPLACE(OwnerAddress,',','.'),2),
PARSENAME(REPLACE(OwnerAddress,',','.'),1)
From PortfolioProject.dbo.Nashvillehousing

ALTER TABLE Nashvillehousing
Add OwnerSplitAddress Nvarchar(255);

Update Nashvillehousing
SET OwnerSplitAddress =PARSENAME(REPLACE(OwnerAddress,',','.'),3)

ALTER TABLE NashvilleHousing
Add OwnerSplitCity Nvarchar(255);

Update Nashvillehousing
SET OwnerSplitCity =PARSENAME(REPLACE(OwnerAddress,',','.'),2)

ALTER TABLE NashvilleHousing
Add OwnerSplitState Nvarchar(255);

Update Nashvillehousing
SET OwnerSplitState =PARSENAME(REPLACE(OwnerAddress,',','.'),1)

Select*from PortfolioProject.dbo.Nashvillehousing

--Change Y and N to YES and NO in "Sold as Vacant" field

Select Distinct(SoldAsVacant),Count(SoldAsVacant)
from PortfolioProject.dbo.Nashvillehousing
Group by SoldAsVacant
order by 2

select SoldAsVacant,CASE When SoldAsVacant = 'Y' THEN 'Yes'
When SoldAsVacant = 'N' THEN 'No'
ELSE SoldAsVacant
END
From PortfolioProject.dbo.Nashvillehousing

Update Nashvillehousing
SET SoldAsVacant= CASE When SoldAsVacant = 'Y' THEN 'Yes'
When SoldAsVacant = 'N' THEN 'No'
ELSE SoldAsVacant
END
From PortfolioProject.dbo.Nashvillehousing

--Removing Duplicates
;WITH RowNumCTE AS (
   SELECT *,
      ROW_NUMBER() OVER (
         PARTITION BY ParcelID,
               PropertyAddress,
                       SalePrice,
                        SaleDate,

                    LegalReference 
                    ORDER BY UniqueID
        ) AS row_num
    FROM PortfolioProject.dbo.Nashvillehousing
)
DELETE
FROM RowNumCTE
where row_num >1
--ORDER BY PropertyAddress;

--Delete Unused columns
select*
from PortfolioProject.dbo.Nashvillehousing

ALTER TABLE PortfolioProject.dbo.Nashvillehousing
DROP  COLUMN OwnerAddress,TaxDistrict,PropertyAddress,SaleDate