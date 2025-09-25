const cds = require('@sap/cds')

module.exports = class AdopterService extends cds.ApplicationService {

    init(){
        this.on('Adopt','Animals', async (req) =>{

            const adopterID =  await this.getAdopterID(req);
            const { Animals } = cds.entities;
            const animalID = req.params[0]?.ID;

            await UPDATE.entity(Animals).with({
                adoptionStatus_code : "AD",
                adopter_ID : adopterID,
            }).where({
                ID : animalID,
            });
        });

        this.on('Update','Animals', async(req)=>{
            const adopterID = await this.getAdopterID(req);
            const { Adopters } = cds.entities;
            const {name, address, phone, email} = req.data

            await UPDATE.entity(Adopters).with({
                name : name,
                address : address,
                phone : phone,
                email : email,
            }).where({
                ID : adopterID,
            });
        });
        

        return super.init();
    }

    async getAdopterID(req){
        const { Adopters } = cds.entities;
        console.log(req.user.id);
        const { name, address, phone , email} = req.data;
        const result = await SELECT.one(Adopters, (A) => A.ID).where({
            createdBy : req.user.id,
        });
        console.log(result)
        if(!result){
            await INSERT.into(Adopters).entries({
                name: name,
                address:address,
                phone:phone,
                email:email,
            });
            const { ID } = await SELECT.one(Adopters, (A) => A.ID).where({
                createdBy : req.user.id,
            });
            return ID;
        } else{
            const { ID } = result;
            return ID;
        }
    }
}